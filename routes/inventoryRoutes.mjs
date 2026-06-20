import express from "express";
import InventoryController from "../controler/inventoryController.mjs";
import authMiddleware from "../utils/authMiddleware.mjs"
import multer from "multer";

const router = express.Router();

// Multer for image item files (max 2MB)
const imageInventory = multer.memoryStorage();
const uploadImage = multer({
  storage: imageInventory,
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

// public routes
router.get("/available", InventoryController.getAvailableItems);

router.post("/", authMiddleware, InventoryController.createItem);
router.put("/:id", authMiddleware, InventoryController.updateItem);
router.delete("/:id", authMiddleware, InventoryController.deleteItem);
router.get("/", authMiddleware, InventoryController.getAllItems);

router.post(
  "/upload-item-photo/:id",
  authMiddleware,
  uploadImage.single("foto"),
  InventoryController.uploadItemPhoto
);

export default router;