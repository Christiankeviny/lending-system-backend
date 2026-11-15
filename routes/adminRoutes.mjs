import express from "express";
import AdminController from "../controler/adminController.mjs";
import authMiddleware from "../utils/authMiddleware.mjs";
import multer from "multer";
import rateLimit from "express-rate-limit";

const router = express.Router();

//QoS auth 15 menit per 5 tries per 1 IP
const authLimiter = rateLimit({
  windowMs: 15 * 60 * 1000, // 15 minutes
  max: 5, // Limit 5 requests per IP
  message: {
    success: false,
    message: "Terlalu banyak percobaan, silakan coba lagi setelah 15 menit."
  }
});

//QoS login 15 menit per 20 tries per 1 IP
const loginLimiter = rateLimit({                                                                                                        
      windowMs: 15 * 60 * 1000, // 15 minutes                                                                                               
      max: 20, // 20 kali per IP                                                                             
      skipSuccessfulRequests: true, // penting: berhasil login, limitnya gk keitung                          
      message: {                                                                                                                            
        success: false,                                                                                                                     
        message: "Terlalu banyak percobaan login yang gagal, silakan coba lagi setelah 15 menit."                                           
      }                                                                                                                                     
    });

// Multer for Excel files (max 15MB)
const excelStorage = multer.memoryStorage();
const uploadExcel = multer({
  storage: excelStorage,
  limits: { fileSize: 15 * 1024 * 1024 },
  fileFilter: (req, file, cb) => {
    if (
      file.mimetype ===
        "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet" ||
      file.mimetype === "application/vnd.ms-excel" ||
      file.originalname.match(/\.(xlsx|xls)$/i)
    ) {
      cb(null, true);
    } else {
      cb(new Error("only excel files are allowed"));
    }
  },
});

// Multer for image files (max 2MB)
const imageStorage = multer.memoryStorage();
const uploadImage = multer({
  storage: imageStorage,
  limits: { fileSize: 2 * 1024 * 1024 },
  fileFilter: (req, file, cb) => {
    const allowedMimeTypes = ['image/jpeg', 'image/jpg', 'image/png', 'image/webp'];
    if (allowedMimeTypes.includes(file.mimetype)) {
      cb(null, true);
    } else {
      cb(new Error("only image files (JPEG, JPG, PNG, WEBP) are allowed"));
    }
  },
});

router.post("/login",loginLimiter, AdminController.login);
router.post("/forgot-password", authLimiter, AdminController.forgotPassword);
router.post("/reset-password", authLimiter, AdminController.resetPassword);

router.post(
  "/import-excel",
  authMiddleware,
  uploadExcel.single("excelFile"),
  AdminController.importMahasiswa
);

router.get(
  "/top-lending-items",
  authMiddleware,
  AdminController.getTopLendingItems,
);
router.get(
  "/low-stock-items",
  authMiddleware,
  AdminController.getLowStockItems,
);
router.get("/inventory", authMiddleware, AdminController.getInventoryData);
router.get(
  "/inventory-summary",
  authMiddleware,
  AdminController.getInventorySummary,
);

router.get(
  "/classes-overview",
  authMiddleware,
  AdminController.getClassOverview,
);
router.get("/classes-table", authMiddleware, AdminController.getClassTable);

router.get(
  "/get-mahasiswa-by-prodi/:nama_prodi",
  AdminController.getMahasiswaByProgramStudy,
);

router.get("/current-loans", authMiddleware, AdminController.getCurrentLoans);
router.get(
  "/history-log",
  authMiddleware,
  AdminController.getAllBorrowTransactions,
);
router.put(
  "/update-mahasiswa/:nim",
  authMiddleware,
  AdminController.updateMahasiswa,
);
router.get("/classes/:id", authMiddleware, AdminController.getClassDetails);

// public routes
router.get("/classes", AdminController.getAllClasses);
router.get("/rooms", AdminController.getAllRooms);
router.get("/lecturers", AdminController.getAllLecturers);
router.get("/program-studies", AdminController.getAllProgramStudies);
router.get("/schedule-active", AdminController.getActiveSchedules);

export default router;
