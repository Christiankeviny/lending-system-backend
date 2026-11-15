import express from "express";
import {
  borrowRequestValidation,
  completeTransactionValidation,
  signUpStudentValidation,
} from "../utils/validation.mjs";
import BorrowController from "../controler/borrowController.mjs";
import authMiddleware from "../utils/authMiddleware.mjs";
import multer from "multer";

const router = express.Router();

const imageCard = multer.memoryStorage();
const uploadImage = multer({
  storage: imageCard,
  limits: { fileSize: 2 * 1024 * 1024 },
  fileFilter: (req, file, cb) => {
    const allowedMimeTypes = [
      "image/jpeg",
      "image/jpg",
      "image/png",
      "image/webp",
    ];
    if (allowedMimeTypes.includes(file.mimetype)) {
      cb(null, true);
    } else {
      cb(new Error("only image files (JPEG, JPG, PNG, WEBP) are allowed"));
    }
  },
});

router.post("/signup-student", signUpStudentValidation, BorrowController.signUpStudent);

router.post(
  "/upload-kartu/:nim",
  authMiddleware,
  uploadImage.single("foto"),
  BorrowController.uploadStudentCard
);
router.get("/status/:nim", BorrowController.getUserBorrowStatus);

router.get("/student-photo/:nim", BorrowController.getStudentCardPhoto);

router.post(
  "/request",
  borrowRequestValidation,
  BorrowController.submitBorrowRequest
);

router.get("/pending-requests", BorrowController.getPendingRequest);
router.get(
  "/scan/:barcode",
  authMiddleware,
  BorrowController.processBarcodeScan,
);
router.put(
  "/complete/:transactionId",
  authMiddleware,
  completeTransactionValidation,
  BorrowController.completeTransaction,
);

router.put(
  "/accept/:transactionId",
  authMiddleware,
  BorrowController.acceptBorrowRequest,
);
router.put(
  "/reject/:transactionId",
  authMiddleware,
  BorrowController.rejectBorrowRequest,
);
router.post(
  "/return-by-barcode",
  authMiddleware,
  BorrowController.returnItemByBarcode,
);
router.post(
  "/direct-lending",
  authMiddleware,
  BorrowController.directAdminLending,
);

export default router;
