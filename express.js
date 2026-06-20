import cors from "cors";
import dotenv from "dotenv";
import express from "express";
import http from "http";
import { Server as SocketIOServer } from "socket.io";
import adminRoutes from "./routes/adminRoutes.mjs";
import borrowRoutes from "./routes/borrowRoutes.mjs";
import inventoryRoutes from "./routes/inventoryRoutes.mjs";
import { initializeSocket } from "./services/socketService.mjs";
import {
  autoRejectAllExpiredRequests,
  updateOverdueItems,
} from "./utils/borrowUtils.mjs";

dotenv.config();
const app = express();
const server = http.createServer(app);
const io = new SocketIOServer(server, {
  cors: {
    origin: "http://localhost:5173",
    methods: ["GET", "POST", "PUT", "DELETE"],
  },
});
app.use(cors());
app.use(express.json());

initializeSocket(io);
// initialze
app.use("/api/admin", adminRoutes);
app.use("/api/inventory", inventoryRoutes);
app.use("/api/borrow", borrowRoutes);

setInterval(async () => {
  try {
    await updateOverdueItems();
    await autoRejectAllExpiredRequests();
  } catch (error) {
    console.error("Error running overdue items update job:", error);
  }
}, 10 * 60 * 1000);

app.get("/api/health", (req, res) => {
  res.json({ status: "ok" });
});

// Middleware untuk parsing body request (untuk method POST)
const PORT = 3000;
server.listen(PORT, () => {
  console.log(`Server berjalan pada http://localhost:${PORT}`);
});