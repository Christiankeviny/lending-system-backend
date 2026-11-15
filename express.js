import cors from "cors";
import dotenv from "dotenv";
import express from "express";
import http from "http";
import { Server as SocketIOServer } from "socket.io";
import adminRoutes from "./routes/adminRoutes.mjs";
import borrowRoutes from "./routes/borrowRoutes.mjs";
import inventoryRoutes from "./routes/inventoryRoutes.mjs";
import notificationRoutes from "./routes/notificationRoutes.mjs";
import { initializeSocket } from "./services/socketService.mjs";
import {
  autoRejectAllExpiredRequests,
  updateOverdueItems,
  notifyApproachingOverdueItems,
} from "./utils/borrowUtils.mjs";

dotenv.config();
const app = express();
const server = http.createServer(app);
const io = new SocketIOServer(server, {
  cors: {
    origin: process.env.FRONTEND_URL || "*",
    methods: ["GET", "POST", "PUT", "DELETE"],
  },
});
app.use(cors());
app.use(express.json());

initializeSocket(io); // initialze buat websocket biar bisa listening 

app.use("/api/admin", adminRoutes);
app.use("/api/inventory", inventoryRoutes);
app.use("/api/notifications", notificationRoutes);
app.use("/api/borrow", borrowRoutes);

setInterval(async () => {
  try {
    await notifyApproachingOverdueItems();
    await updateOverdueItems();
    await autoRejectAllExpiredRequests();
  } catch (error) {
    console.error("Error running scheduled background jobs:", error);
  }
}, 60 * 1000); // Setiap 1 menit

app.get("/api/health", (req, res) => {
  res.json({ status: "ok" });
});

// Middleware untuk parsing body request (untuk method POST)
const PORT = 3000;
server.listen(PORT, () => {
  console.log(`Server berjalan pada http://localhost:${PORT}`);
});