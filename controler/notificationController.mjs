import NotificationService from "../services/notificationService.mjs";

class NotificationController {
  static async subscribe(req, res) {
    try {
      const { identifier, userType, subscription } = req.body;
      if (!identifier || !userType || !subscription) {
        return res.status(400).json({ 
          success: false, 
          message: "Data tidak lengkap" 
        });
      }

      await NotificationService.saveSubscription(identifier, userType, subscription);
      res.status(201).json({ 
        success: true, 
        message: "Berhasil berlangganan notifikasi" 
      });
    } catch (error) {
      console.error("Subscribe Error:", error);
      res.status(500).json({ 
        success: false, 
        message: "Gagal berlangganan notifikasi" 
      });
    }
  }

  static async testPush(req, res) {
    try {
      const { identifier } = req.body;
      await NotificationService.sendNotification(identifier, {
        title: "Test Notifikasi",
        body: "Ini adalah notifikasi percobaan dari PNJ Pinjam!",
      });
      res.json({ 
        success: true, 
        message: "Notifikasi dikirim" });
    } catch (error) {
      console.error("Test Push Error:", error);
      res.status(500).json({ 
        success: false, 
        message: "Gagal mengirim notifikasi" });
    }
  }
}

export default NotificationController;
