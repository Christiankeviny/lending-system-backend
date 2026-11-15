import pool from "../data/db_setting.mjs";
import jwt from "jsonwebtoken";
import bcrypt from "bcryptjs";
import xlsx from "xlsx";
import crypto from "crypto";
import { Resend } from "resend";
import {
  detectFileType,
  parseBMM,
  parsePerColumn,
  parsePerSheet,
  parseTL,
  parseTOLI,
} from "../utils/excelParserV2.mjs";
import {
  extractAcademicYear,
  standardizeProdiName,
} from "../utils/importUtils.mjs";

const resend = new Resend(process.env.RESEND_API_KEY);

class AdminService {
  // function buat login admin
  static async login(username, password) {
    const [users] = await pool.execute(
      "SELECT * FROM admin_users WHERE username = ?",
      [username],
    );

    if (users.length === 0) {
      throw new Error("Username tidak ditemukan");
    }
    const user = users[0];
    const isPasswordValid = await bcrypt.compare(password, user.password_hash);

    if (!isPasswordValid) {
      throw new Error("Password Salah");
    }
    const token = jwt.sign(
      {
        admin_id: user.admin_id,
        username: user.username,
        role: user.role,
      },
      process.env.JWT_SECRET || "rahasia",
      { expiresIn: "24h" },
    );

    return {
      token,
      admin: {
        admin_id: user.admin_id,
        username: user.username,
        nama_lengkap: user.nama_lengkap,
        role: user.role,
      },
    };
  }

  static async forgotPassword(email) {
    const [users] = await pool.execute(
      "SELECT * FROM admin_users WHERE email = ?",
      [email],
    );
    if (users.length === 0) {
      throw new Error("forgotPassword.error.emailNotFound");
    }
    const user = users[0];

    // Generate token dan set masa berlaku 1 jam
    const resetToken = crypto.randomBytes(32).toString("hex");

    await pool.execute(
      "UPDATE admin_users SET reset_token = ?, reset_token_expiry = DATE_ADD(NOW(), INTERVAL 1 HOUR) WHERE admin_id = ?",
      [resetToken, user.admin_id],
    );

    // reset link yang dikirim lewat resend ke email terdaftar
    const baseUrl = process.env.FRONTEND_URL || "http://localhost:5173";
    const resetLink = `${baseUrl}/reset-password?token=${resetToken}`;
    // format email yang dikirim dan pake HTML
    try {
      await resend.emails.send({
        from: 'Lending System Admin <onboarding@resend.dev>',
        to: email,
        subject: 'Reset Kata Sandi Anda - Lending System',
        html: `
          <div style="font-family: sans-serif; max-width: 600px; margin: 0 auto; border: 1px solid #eee; padding: 20px; border-radius: 8px;">
            <h2 style="color: #333; text-align: center;">Permintaan Reset Kata Sandi</h2>
            <p style="color: #555; line-height: 1.6;">Kami menerima permintaan untuk mereset kata sandi akun Admin Anda. Klik tombol di bawah ini untuk membuat kata sandi baru:</p>
            <div style="text-align: center; margin: 30px 0;">
              <a href="${resetLink}" style="background-color: #048494; color: white; padding: 12px 24px; text-decoration: none; border-radius: 6px; font-weight: bold; display: inline-block;">Reset Kata Sandi</a>
            </div>
            <p style="color: #555; line-height: 1.6;">Tautan ini hanya berlaku selama 1 jam. Jika Anda tidak meminta reset sandi, Anda dapat mengabaikan email ini dengan aman.</p>
            <hr style="border: none; border-top: 1px solid #eee; margin: 20px 0;" />
            <p style="color: #888; font-size: 12px; text-align: center;">Hormat kami,<br/>Tim Administrator Lending System</p>
          </div>
        `
      });
    } catch (error) {
      console.error("Error sending reset email with Resend:", error);
      throw new Error("Gagal mengirim email reset password");
    }

    return { message: "forgotPassword.success" };
  }

  static async resetPassword(token, newPassword) {
    const [users] = await pool.execute(
      "SELECT * FROM admin_users WHERE reset_token = ? AND reset_token_expiry > NOW()",
      [token],
    );
    if (users.length === 0) throw new Error("resetPassword.error.invalidToken");

    const user = users[0];
    const hashedPassword = await bcrypt.hash(newPassword, 10);
    await pool.execute(
      "UPDATE admin_users SET password_hash = ?, reset_token = NULL, reset_token_expiry = NULL WHERE admin_id = ?",
      [hashedPassword, user.admin_id],
    );
    return { message: "Kata sandi berhasil diperbarui" };
  }

  static async getTopLendingItems() {
    const query = `
    SELECT 
      i.tipe_nama_barang as name,
      SUM(CASE WHEN DATE(t.waktu_checkout) = CURDATE() THEN 1 ELSE 0 END) AS borrowed_today,
      SUM(CASE WHEN DATE(t.waktu_pengembalian_sebenarnya) = CURDATE() THEN 1 ELSE 0 END) AS returned_today
    FROM inventory i
    LEFT JOIN transaksi t ON i.id_barang = t.id_barang
    GROUP BY i.tipe_nama_barang
    HAVING SUM(CASE WHEN DATE(t.waktu_checkout) = CURDATE() THEN 1 ELSE 0 END) > 0 
        OR SUM(CASE WHEN DATE(t.waktu_pengembalian_sebenarnya) = CURDATE() THEN 1 ELSE 0 END) > 0
    ORDER BY borrowed_today DESC, returned_today DESC
    LIMIT 10
    `;

    const [rows] = await pool.execute(query);

    const itemsWithTotal = rows.map((item) => {
      return {
        name: item.name,
        borrowedToday: parseInt(item.borrowed_today) || 0,
        returnedToday: parseInt(item.returned_today) || 0,
      };
    });

    return itemsWithTotal;
  }

  static async getLowStockItems() {
    const query = `
    SELECT 
      i.tipe_nama_barang as name,
      COUNT(DISTINCT CASE WHEN i.status IN ('rusak', 'diperbaiki') THEN i.id_barang END) as broken,
      COUNT(DISTINCT CASE WHEN i.status = 'hilang' THEN i.id_barang END) as lost,
      COUNT(DISTINCT CASE WHEN i.status IN ('tersedia', 'dipinjam') THEN i.id_barang END) as useable
    FROM inventory i
    GROUP BY i.tipe_nama_barang
    `;

    const [rows] = await pool.execute(query);

    let totalBroken = 0;
    let totalLost = 0;
    let totalUseable = 0;

    const itemSpecificData = rows.map((row) => {
      const broken = parseInt(row.broken) || 0;
      const lost = parseInt(row.lost) || 0;
      const useable = parseInt(row.useable) || 0;

      totalBroken += broken;
      totalLost += lost;
      totalUseable += useable;

      return {
        name: row.name,
        data: [
          { id: "useable", value: useable },
          { id: "broken", value: broken },
          { id: "lost", value: lost },
        ],
      };
    });

    return {
      overall: [
        { id: "useable", value: totalUseable },
        { id: "broken", value: totalBroken },
        { id: "lost", value: totalLost },
      ],
      items: itemSpecificData,
    };
  }

  static async getInventorySummary() {
    const [summary] = await pool.execute(`
      SELECT 
        COUNT(CASE WHEN status = 'tersedia' THEN 1 END) as quantity_in_hand,
        COUNT(CASE WHEN status IN ('dipinjam','diperbaiki') THEN 1 END) as to_be_received
      FROM inventory
      `);

    return {
      quantityInHand: summary[0].quantity_in_hand,
      toBeReceived: summary[0].to_be_received,
    };
  }

  static async getInventoryData(limit = 10, offset = 0) {
    // Reuse the history log query so the dashboard shows the newest borrow requests!
    return this.getAllBorrowTransactions(limit, offset);
  }

  static async getClassOverview() {
    const queries = [
      "SELECT COUNT(*) as total_classes FROM prodi",
      "SELECT COUNT(*) as total_students FROM mahasiswa",
      'SELECT COUNT(*) as active_loans FROM transaksi WHERE status_peminjaman = "dipinjam"',
      'SELECT COUNT(DISTINCT p.nama_prodi) as active_classes FROM prodi p JOIN mahasiswa m ON p.nama_prodi = m.nama_prodi JOIN transaksi t ON m.nim = t.nim WHERE t.status_peminjaman IN ("dipinjam")',
    ];

    const results = await Promise.all(
      queries.map((query) => pool.execute(query)),
    );
    return {
      total_classes: results[0][0][0].total_classes,
      total_students: results[1][0][0].total_students,
      active_loans: results[2][0][0].active_loans,
      active_classes: results[3][0][0].active_classes,
    };
  }

  static async getClassesTable(limit = 10, offset = 0) {
    const countQuery = `SELECT COUNT(*) as total FROM prodi`;
    const [countResult] = await pool.execute(countQuery);
    const total = countResult[0].total;
    const query = `
    SELECT
    p.nama_prodi as class_name,
    COUNT(DISTINCT m.nim) as total_students_per_kelas,
    COUNT(t.peminjaman_id) as active_loans_per_kelas,
    CASE
        WHEN COUNT(t.peminjaman_id) > 0 THEN 'active'
        ELSE 'inactive'
    END as status
    FROM prodi p
    LEFT JOIN mahasiswa m on p.nama_prodi = m.nama_prodi
    LEFT JOIN transaksi t ON m.nim = t.nim
        AND t.status_peminjaman = 'dipinjam'
    GROUP BY p.nama_prodi
    ORDER BY p.nama_prodi ASC
    LIMIT ? OFFSET ?
    `;
    const [rows] = await pool.query(query, [Number(limit), Number(offset)]);
    return {
      data: rows,
      total: total,
    };
  }

  static async createMahasiswa(mahasiswaData) {
    const { nim, nama_mahasiswa, nama_prodi } = mahasiswaData;

    const [existing] = await pool.execute(
      "SELECT nim FROM mahasiswa WHERE nim = ?",
      [nim],
    );

    if (existing.length > 0) {
      throw new Error("NIM sudah terdaftar");
    }

    const [prodiCheck] = await pool.execute(
      "SELECT nama_prodi FROM prodi WHERE nama_prodi = ?",
      [nama_prodi],
    );

    if (prodiCheck.length === 0) {
      throw new Error("Program studi tidak ditemukan");
    }

    await pool.execute(
      "INSERT INTO mahasiswa (nim,nama_mahasiswa,nama_prodi,mahasiswa_aktif) VALUES (?,?,?,1)",
      [nim, nama_mahasiswa, nama_prodi],
    );

    return {
      message: "Mahasiswa berhasil dibuat",
      data: { nim, nama_mahasiswa, nama_prodi },
    };
  }

  static async getMahasiswaByProgramStudy(nama_prodi, limit = 10, offset = 0) {
    const [prodiCheck] = await pool.execute(
      "SELECT nama_prodi FROM prodi WHERE nama_prodi = ?",
      [nama_prodi],
    );

    if (prodiCheck.length === 0) {
      throw new Error("Program studi tidak ditemukan");
    }

    const query = `
      SELECT 
        m.nim,
        m.nama_mahasiswa,
        m.nama_prodi,
        m.mahasiswa_aktif,
        m.created_at,
        p.kepanjangan_prodi,
        COUNT(t.peminjaman_id) as total_peminjaman,
        COUNT(CASE WHEN t.status_peminjaman IN ('dipinjam','terlambat') THEN 1 END) as active_loans
      FROM mahasiswa m
      LEFT JOIN prodi p ON m.nama_prodi = p.nama_prodi
      LEFT JOIN transaksi t ON m.nim = t.nim
      WHERE m.nama_prodi = ?
      GROUP BY m.nim, m.nama_mahasiswa, m.mahasiswa_aktif, m.created_at, p.kepanjangan_prodi
      ORDER BY m.nama_mahasiswa ASC
      LIMIT ? OFFSET ?
    `;

    const [rows] = await pool.execute(query, [nama_prodi, limit, offset]);
    return {
      programStudi: prodiCheck[0],
      mahasiswa: rows,
      total: rows.length,
    };
  }

  static async updateMahasiswa(nim, mahasiswaData) {
    const { nama_mahasiswa, nama_prodi, mahasiswa_aktif } = mahasiswaData;

    const [existing] = await pool.execute(
      "SELECT nama_prodi FROM prodi WHERE nama_prodi = ?",
      [nama_prodi],
    );

    if (existing.length === 0) {
      throw new Error("Mahasiswa tidak ditemukan");
    }

    if (nama_prodi) {
      const [prodiCheck] = await pool.execute(
        "SELECT nama_prodi FROM prodi WHERE nama_prodi = ?",
        [nama_prodi],
      );

      if (prodiCheck.length === 0) {
        throw new Error("Program studi tidak ditemukan");
      }
    }
    const updateData = {};
    const params = [];

    if (nama_mahasiswa !== undefined) {
      updateData.nama_mahasiswa = nama_mahasiswa;
    }
    if (nama_prodi !== undefined) {
      updateData.nama_prodi = nama_prodi;
    }
    if (mahasiswa_aktif !== undefined) {
      updateData.mahasiswa_aktif = mahasiswa_aktif;
    }

    if (Object.keys(updateData).length === 0) {
      throw new Error("Tidak ada data yang di update");
    }

    const setUpdate = Object.keys(updateData)
      .map((key) => `${key} = ?`)
      .join(", ");
    params.push(...Object.values(updateData), nim);

    await pool.execute(
      `UPDATE mahasiswa SET ${setUpdate} WHERE nim = ?`,
      params,
    );

    return {
      message: "Mahasiswa berhasil di update",
      data: { nim, ...updateData },
    };
  }

  static async importMahasiswa(
    excelBuffer,
    nama_prodi = null,
    templateType = null,
  ) {
    try {
      const workbook = xlsx.read(excelBuffer, { type: "buffer" });
      const fileType = detectFileType(workbook);

      let parsedStudents;
      switch (fileType) {
        case "bmm":
          parsedStudents = parseBMM(workbook);
          break;
        case "toli":
          parsedStudents = parseTOLI(workbook);
          break;
        case "tl":
          parsedStudents = parseTL(workbook);
        default:
          if (fileType === "perColumn") {
            parsedStudents = parsePerColumn(workbook, null);
          } else {
            parsedStudents = parsePerSheet(workbook);
          }
          break;
      }

      if (parsedStudents.length === 0) {
        throw new Error(
          "Tidak ada data mahasiswa yang valid ditemukan di file ini",
        );
      }

      // group students by theri class group (prodi)
      const studentsByProdi = {};

      parsedStudents.forEach((student) => {
        const stantardizedProdi = standardizeProdiName(
          student.class_group || "",
        );
        if (!studentsByProdi[stantardizedProdi]) {
          studentsByProdi[stantardizedProdi] = [];
        }
        studentsByProdi[stantardizedProdi].push(student);
      });

      let studentsToProcess = parsedStudents;
      if (nama_prodi) {
        const standardizedSelectedProdi = standardizeProdiName(nama_prodi);
        studentsToProcess = studentsByProdi[standardizedSelectedProdi] || [];
        if (studentsToProcess.length === 0) {
          throw new Error(
            `Tidak ada mahasiswa dari prodi ${standardizedSelectedProdi} yang ditemukan dalam file excel`,
          );
        }
      }

      const connection = await pool.getConnection();
      const results = {
        total_processed: studentsToProcess.length,
        successful_imports: 0,
        failed_imports: 0,
        errors: [],
        imported_students: [],
      };

      try {
        await connection.beginTransaction();
        for (const student of studentsToProcess) {
          try {
            if (!/^\d+$/.test(student.nim)) {
              results.errors.push({
                nim: student.nim,
                name: student.name,
                error: "NIM harus berupa angka",
              });

              results.failed_imports++;
              continue;
            }

            const [existing] = await connection.execute(
              "SELECT nim FROM mahasiswa WHERE nim = ?",
              [student.nim],
            );

            if (existing.length > 0) {
              results.failed_imports++;
              continue;
            }
            let finalNamaProdi = standardizeProdiName(
              student.class_group || "",
            );

            if (finalNamaProdi) {
              finalNamaProdi = finalNamaProdi.replace(/\s/g, "");
            }

            if (!finalNamaProdi && nama_prodi) {
              finalNamaProdi = standardizeProdiName(nama_prodi);
              if (finalNamaProdi) {
                finalNamaProdi = finalNamaProdi.replace(/\s/g, "");
              }
            }

            if (!finalNamaProdi) {
              results.errors.push({
                nim: student.nim,
                name: student.name,
                error: "tidak dapat menentukan prodi mahasiswa",
              });
              results.failed_imports++;
              continue;
            }

            const academicYear = extractAcademicYear(student.nim);
            if (!academicYear) {
              results.errors.push({
                nim: student.nim,
                name: student.name,
                error: "tidak dapat menentukan tahun angkatan dari nim",
              });
              results.failed_imports++;
              continue;
            }

            const [prodiCheck] = await connection.execute(
              "SELECT nama_prodi FROM prodi WHERE nama_prodi = ?",
              [finalNamaProdi],
            );

            if (prodiCheck.length === 0) {
              await connection.execute(
                "INSERT INTO prodi (nama_prodi, kepanjangan_prodi, tahun_angkatan) VALUES (?, ?, ?)",
                [finalNamaProdi, finalNamaProdi, academicYear],
              );
            }

            await connection.execute(
              "INSERT INTO mahasiswa (nim, nama_mahasiswa, nama_prodi, mahasiswa_aktif) VALUES (?, ?, ?, 1)",
              [student.nim, student.name.trim(), finalNamaProdi],
            );

            results.successful_imports++;
            results.imported_students.push({
              nim: student.nim,
              nama_mahasiswa: student.name.trim(),
              nama_prodi: finalNamaProdi,
              class_group: student.class_group,
            });
          } catch (error) {
            results.errors.push({
              nim: student.nim,
              name: student.name,
              error: error.message,
            });
            results.failed_imports++;
          }
        }

        await connection.commit();
      } catch (error) {
        await connection.rollback();
        throw error;
      } finally {
        connection.release();
      }
      return results;
    } catch (error) {
      throw new Error(`Gagal memproses file excel: ${error.message}`);
    }
  }

  static async getCurrentLoans() {
    const query = `
    SELECT 
      t.peminjaman_id,
      t.nim,
      t.nip,
      COALESCE(m.nama_mahasiswa, d.nama_dosen) as nama_peminjam,
      i.tipe_nama_barang,
      t.waktu_checkout,
      t.waktu_pengembalian_dijanjikan,
      TIMESTAMPDIFF(DAY, NOW(), t.waktu_pengembalian_dijanjikan) as days_remaining
      FROM transaksi t
      LEFT JOIN mahasiswa m ON t.nim = m.nim
      LEFT JOIN dosen d ON t.nip = d.nip
      JOIN inventory i ON t.id_barang = i.id_barang
      WHERE t.status_peminjaman IN ('dipinjam','terlambat')
      ORDER BY t.waktu_checkout DESC
      LIMIT 20
      `;

    const [rows] = await pool.execute(query);
    return rows;
  }

  static async getAllBorrowTransactions(limit = 10, offset = 0, filters = {}) {
    let whereClauses = [];
    let queryParams = [];

    if (filters.status) {
      whereClauses.push("t.status_peminjaman = ?");
      queryParams.push(filters.status);
    }
    if (filters.searchName) {
      whereClauses.push("(m.nama_mahasiswa LIKE ? OR d.nama_dosen LIKE ?)");
      queryParams.push(`%${filters.searchName}%`, `%${filters.searchName}%`);
    }
    if (filters.overdueDate) {
      whereClauses.push("DATE(t.waktu_pengembalian_dijanjikan) = ?");
      queryParams.push(filters.overdueDate);
    }

    const whereString = whereClauses.length > 0 ? "WHERE " + whereClauses.join(" AND ") : "";

    const countQuery = `
    SELECT COUNT(*) as total FROM transaksi t
    LEFT JOIN mahasiswa m ON t.nim = m.nim
    LEFT JOIN dosen d ON t.nip = d.nip
    LEFT JOIN prodi p ON (m.nama_prodi = p.nama_prodi OR t.nama_prodi = p.nama_prodi)
    ${whereString}`;

    const [countResult] = await pool.execute(countQuery, queryParams);
    const total = countResult[0].total;

    const query = `
    SELECT
      t.peminjaman_id,
      t.nim,
      t.nip,
      COALESCE(m.nama_mahasiswa, d.nama_dosen) as nama_peminjam,
      COALESCE(m.nama_prodi, t.nama_prodi) as nama_prodi,
      i.barcode,
      i.tipe_nama_barang,
      i.brand,
      i.model,
      t.waktu_checkout,
      t.waktu_pengembalian_dijanjikan,
      t.waktu_pengembalian_sebenarnya,
      t.status_peminjaman,
      k.nama_kelas,
      d.nama_dosen,
      r.nomor_ruangan,
      t.notes_checkout,
      t.notes_checkin,
      t.created_at
    FROM transaksi t
    LEFT JOIN mahasiswa m ON t.nim = m.nim
    LEFT JOIN dosen d ON t.nip = d.nip
    LEFT JOIN prodi p ON (m.nama_prodi = p.nama_prodi OR t.nama_prodi = p.nama_prodi)
    LEFT JOIN inventory i ON t.id_barang = i.id_barang
    LEFT JOIN jadwal j ON t.jadwal_id = j.id_jadwal
    LEFT JOIN kelas k ON j.id_kelas = k.id_kelas
    LEFT JOIN dosen d2 ON j.nip = d2.nip
    LEFT JOIN ruangan r ON j.id_ruangan = r.id_ruangan
    ${whereString}
    ORDER BY t.created_at DESC
    LIMIT ${Number(limit)} OFFSET ${Number(offset)}
    `;

    const [rows] = await pool.execute(query, queryParams);
    const data = rows.map((row) => {
      // Tambahkan pengecekan untuk menghindari error jika notes_checkout undefined
      let metadata = {};
      if (row.notes_checkout) {
        try {
          metadata = JSON.parse(row.notes_checkout);
        } catch (error) {
          console.error(
            "Error parsing notes_checkout:",
            error,
            "Row data:",
            row,
          );
          metadata = {};
        }
      }

      return {
        ...row,
        lecturer_name: metadata.lecturer_name || row.nama_dosen,
        class_name: metadata.class_name || row.nama_kelas,
      };
    });

    return {
      data: data,
      total: total,
    };
  }

  static async getAllClasses() {
    const query = `
    SELECT 
      id_kelas,
      kode_kelas,
      nama_kelas,
      sks
    FROM kelas
    ORDER BY nama_kelas ASC
    `;

    const [rows] = await pool.execute(query);
    return rows;
  }
  static async getAllRooms() {
    const query = `
    SELECT 
      id_ruangan,
      nomor_ruangan,
      gedung
    FROM ruangan
    ORDER BY nomor_ruangan ASC
    `;

    const [rows] = await pool.execute(query);
    return rows;
  }
  static async getAllLecturers() {
    const query = `
    SELECT 
      nip,
      nama_dosen,
      prodi
    FROM dosen
    ORDER BY nama_dosen ASC
    `;

    const [rows] = await pool.execute(query);
    return rows;
  }
  static async getAllProgramStudies() {
    const query = `
    SELECT 
      nama_prodi,
      kepanjangan_prodi,
      tahun_angkatan
    FROM prodi
    ORDER BY nama_prodi ASC
    `;

    const [rows] = await pool.execute(query);
    return rows;
  }

  static async getActiveSchedules() {
    const query = `
    SELECT
      j.id_jadwal,
      j.hari_dalam_seminggu,
      j.waktu_mulai,
      j.waktu_berakhir,
      k.nama_kelas,
      d.nama_dosen,
      r.nomor_ruangan
    FROM jadwal j
    LEFT JOIN kelas k ON j.id_kelas = k.id_kelas
    LEFT JOIN dosen d ON j.nip = d.nip
    LEFT JOIN ruangan r ON j.id_ruangan = r.id_ruangan
    ORDER BY
      CASE j.hari_dalam_seminggu
        WHEN 'Senin' THEN 1
        WHEN 'Selasa' THEN 2
        WHEN 'Rabu' THEN 3
        WHEN 'Kamis' THEN 4
        WHEN 'Jumat' THEN 5
        WHEN 'Sabtu' THEN 6
        WHEN 'Minggu' THEN 7
      END,
      j.waktu_mulai ASC
    `;

    const [rows] = await pool.execute(query);
    return rows;
  }

  static async getClassDetails(prodiName) {
    const [prodiInfo] = await pool.execute(
      "SELECT * FROM prodi WHERE nama_prodi = ?",
      [prodiName],
    );

    if (prodiInfo.length === 0) {
      return null;
    }

    const [scheduleInfo] = await pool.execute(
      `
      SELECT
        GROUP_CONCAT(DISTINCT d.nama_dosen SEPARATOR ', ') as lecturers,
        GROUP_CONCAT(DISTINCT r.nomor_ruangan SEPARATOR ', ') as rooms,
        GROUP_CONCAT(DISTINCT CONCAT(j.hari_dalam_seminggu, ' ', j.waktu_mulai, '-', j.waktu_berakhir) SEPARATOR '; ') as schedules
      FROM jadwal j
      LEFT JOIN dosen d ON j.nip = d.nip
      LEFT JOIN ruangan r ON j.id_ruangan = r.id_ruangan
      WHERE j.nama_prodi = ?
      `,
      [prodiName],
    );

    const [borrowers] = await pool.execute(
      `
      SELECT
        m.nama_mahasiswa as student_name,
        m.nim,
        COUNT(t.peminjaman_id) as number_of_times_borrowing,
        GROUP_CONCAT(
          CASE WHEN t.status_peminjaman = 'dikembalikan' THEN
            CONCAT_WS(' ', i.tipe_nama_barang, '-', i.brand, i.model)
          END SEPARATOR '; '
        ) as returned_items,
        GROUP_CONCAT(
          CASE WHEN t.status_peminjaman IN ('dipinjam','terlambat') THEN
            CONCAT_WS(' ', i.tipe_nama_barang, '-', i.brand, i.model)
          END SEPARATOR '; '
        ) as unreturned_items,
         CASE 
          WHEN COUNT(CASE WHEN t.status_peminjaman IN ('dipinjam', 'terlambat') THEN 1 END) > 0 THEN 'active_borrower'
          ELSE 'inactive_borrower'
        END as borrower_type,
        MAX(t.waktu_checkout) as last_borrow_time,
        COUNT(CASE WHEN t.status_peminjaman IN ('dipinjam','terlambat') THEN 1 END) as active_loans
        FROM mahasiswa m
        LEFT JOIN transaksi t ON m.nim = t.nim
        LEFT JOIN inventory i ON t.id_barang = i.id_barang
        WHERE m.nama_prodi = ?
        GROUP BY m.nim, m.nama_mahasiswa
        ORDER BY active_loans DESC, number_of_times_borrowing DESC, m.nama_mahasiswa ASC
      `,
      [prodiName],
    );

    const borrowersWithLoans = borrowers.filter(
      (b) => b.number_of_times_borrowing > 0,
    );
    const totalBorrowers = borrowersWithLoans.length;
    const activeBorrowers = borrowersWithLoans.filter(
      (b) => b.active_loans > 0,
    ).length;
    const completedBorrowers = totalBorrowers - activeBorrowers;

    return {
      class_info: {
        ...prodiInfo[0],
        lecturers: prodiInfo[0].lecturer || scheduleInfo[0]?.lecturers || "N/A",
        rooms: prodiInfo[0].room || scheduleInfo[0].rooms || "N/A",
        schedules: prodiInfo[0].schedule || scheduleInfo[0].schedules || "N/A",
      },
      borrowers: borrowers,
      statistics: {
        total_borrowers: totalBorrowers,
        active_borrowers: activeBorrowers,
        completed_borrowers: completedBorrowers,
      },
    };
  }
}

export default AdminService;
