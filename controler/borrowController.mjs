import { validationResult } from "express-validator";
import BorrowService from "../services/borrowServices.mjs";
import admin from "../utils/firebaseAdmin.mjs";

class BorrowController {
  static async submitBorrowRequest(req, res) {
    try {
      const errors = validationResult(req);
      if (!errors.isEmpty()) {
        return res.status(400).json({
          success: false,
          message: "validation error",
          errors: errors.array(),
        });
      }
      const result = await BorrowService.submitBorrowRequest(req.body);
      res.status(201).json({
        success: true,
        message:
          "Permintaan peminjaman berhasil disubmit. Silakan datang ke admin dalam 15 menit",
        data: result,
      });
    } catch (error) {
      res.status(400).json({
        success: false,
        message: error.message,
      });
    }
  }

  static async signUpStudent(req, res) {
    try {
      const { firebaseToken, ...studentData } = req.body;

      if (!firebaseToken) {
        return res.status(400).json({
          success: false,
          message: "Token verifikasi Firebase diperlukan. Silakan verifikasi email Anda terlebih dahulu.",
        });
      }

      // Verify Firebase ID token
      const decodedToken = await admin.auth().verifyIdToken(firebaseToken);

      if (!decodedToken.email_verified) {
        return res.status(403).json({
          success: false,
          message: "Email belum diverifikasi",
        });
      }

      // Validate email domain
      if (!decodedToken.email.endsWith("@mhsw.pnj.ac.id")) {
        return res.status(403).json({
          success: false,
          message: "Hanya email kampus mahasiswa PNJ (@mhsw.pnj.ac.id) yang diperbolehkan",
        });
      }

      const result = await BorrowService.signUpStudent(studentData);
      res.status(201).json({
        success: true,
        message: "Mahasiswa berhasil didaftarkan",
        data: result,
      });
    } catch (error) {
      console.error("SignUp Error:", error);
      res.status(400).json({
        success: false,
        message: error.message,
      });
    }
  }

  static async acceptBorrowRequest(req, res) {
    try {
      const { transactionId } = req.params;
      const adminId = req.admin.admin_id;

      const result = await BorrowService.acceptBorrowRequest(
        transactionId,
        adminId
      );

      res.json({
        success: true,
        message: "Permintaan peminjaman diterima",
        data: result,
      });
    } catch (error) {
      res.status(400).json({
        success: false,
        message: error.message,
      });
    }
  }

  static async uploadStudentCard(req, res) {
    try {
      if (!req.file) {
        return res.status(400).json({
          success: false,
          message: "File foto harus diupload",
        });
      }
      if (
        !req.file.mimetype.includes("image") &&
        !req.file.originalname.match(/\.(jpg|jpeg|png|webp)$/i)
      ) {
        return res.status(400).json({
          success: false,
          message: "file harus berformat gambar ( jpg, jpeg, png, webp )",
        });
      }
      
      const { nim } = req.params; 
      const result = await BorrowService.updateStudentCard(nim, req.file.buffer);

      res.json({
        success: true,
        message: "Foto kartu berhasil diupload", 
        data: { nim: nim },
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        message: error.message,
      });
    }
  }

  static async getStudentCardPhoto(req, res) {
    try {
      const { nim } = req.params;
      const photoBuffer = await BorrowService.getStudentCardPhoto(nim);

      res.set("Content-Type", "image/jpeg");
      res.send(photoBuffer);
    } catch (error) {
      res.status(404).json({
        success: false,
        message: error.message,
      });
    }
  }

  static async processBarcodeScan(req, res) {
    try {
      const { barcode } = req.params;
      const itemData = await BorrowService.processBarcodeScan(barcode);

      res.json({
        success: true,
        message: "barcode berhasil dipindai",
        data: itemData,
      });
    } catch (error) {
      res.status(404).json({
        success: false,
        message: error.message,
      });
    }
  }

  static async completeTransaction(req, res) {
    try {
      const errors = validationResult(req);
      if (!errors.isEmpty()) {
        return res.status(400).json({
          success: false,
          message: "validation error",
          errors: errors.array(),
        });
      }

      const { transactionId } = req.params;
      const { item_id, waktu_pengembalian } = req.body;
      const adminId = req.admin.admin_id;

      const result = await BorrowService.completeTransaction(
        transactionId,
        adminId,
        item_id,
        waktu_pengembalian
      );

      const response = {
        success: true,
        message: "Transaksi peminjaman berhasil diselesaikan",
        data: result,
      };

      res.json(response);
    } catch (error) {
      res.status(400).json({
        success: false,
        message: error.message,
      });
    }
  }

  static async rejectBorrowRequest(req, res) {
    try {
      const errors = validationResult(req);
      if (!errors.isEmpty()) {
        return res.status(400).json({
          success: false,
          message: "validation error",
          errors: errors.array(),
        });
      }

      const { transactionId } = req.params;
      const { alasan_penolakan } = req.body;
      const adminId = req.admin.admin_id;

      await BorrowService.rejectBorrowRequest(
        transactionId,
        adminId,
        alasan_penolakan
      );

      res.json({
        success: true,
        message: "Permintaan peminjaman ditolak",
      });
    } catch (error) {
      res.status(400).json({
        success: false,
        message: error.message,
      });
    }
  }

  static async returnItemByBarcode(req, res) {
  try {
    const { barcode, notes } = req.body;
    const adminId = req.admin.admin_id;

    if (!barcode) {
      return res.status(400).json({
        success: false,
        message: "Barcode is required",
      });
    }

    const result = await BorrowService.returnItemByBarcode(
      barcode,
      notes,
      adminId
    );

    res.json({
      success: true,
      message: "Item berhasil dikembalikan",
      data: result,
    });
  } catch (error) {
    res.status(400).json({
      success: false,
      message: error.message,
    });
  }
}

  static async directAdminLending(req, res) {
    try {
      const adminId = req.admin.admin_id;
      const lendingData = {
        ...req.body,
        admin_id: adminId,
      };

      const result = await BorrowService.directAdminLending(lendingData);

      res.json({
        success: true,
        message: "Peminjaman langsung dari admin berhasil",
        data: result,
      });
    } catch (error) {
      res.status(400).json({
        success: false,
        message: error.message,
      });
    }
  }

  static async getUserBorrowStatus(req, res) {
    try {
      const { nim } = req.params;
      const status = await BorrowService.getUserBorrowStatus(nim);
      res.json({
        success: true,
        data: status,
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        message: "gagal mengambil status peminjaman",
        error: error.message,
      });
    }
  }

  static async getPendingRequest(req, res) {
    try {
      const requests = await BorrowService.getPendingRequests();
      res.json({
        success: true,
        data: requests,
        count: requests.length,
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        message: "Gagal mengambil data permintaan",
        error: error.message,
      });
    }
  }
}

export default BorrowController;