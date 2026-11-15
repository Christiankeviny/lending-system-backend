import express from "express";
import NotificationController from "../controler/notificationController.mjs";

const router = express.Router();

router.post("/subscribe", NotificationController.subscribe);
router.post("/test", NotificationController.testPush);

export default router;
