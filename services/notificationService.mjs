import pool from "../data/db_setting.mjs";
import webpush from "web-push";

// web-push VAPID keys di env
webpush.setVapidDetails(
  process.env.VAPID_SUBJECT || 'mailto:admin@pnjpinjam.web.id',
  process.env.VAPID_PUBLIC_KEY,
  process.env.VAPID_PRIVATE_KEY
);

class NotificationService {
  static async saveSubscription(identifier, userType, subscription) {
    const { endpoint, keys } = subscription;
    const { p256dh: p256dh_key, auth } = keys;

    const query = `
      INSERT INTO push_subscriptions (identifier, user_type, endpoint, p256dh_key, auth)
      VALUES (?, ?, ?, ?, ?)
      ON DUPLICATE KEY UPDATE
      endpoint = VALUES(endpoint),
      user_type = VALUES(user_type),
      p256dh_key = VALUES(p256dh_key),
      auth = VALUES(auth),
      created_at = CURRENT_TIMESTAMP
    `;
    await pool.query(query, [identifier, userType, endpoint, p256dh_key, auth]);
  }

  static async removeSubscription(endpoint) {
    const query = `DELETE FROM push_subscriptions WHERE endpoint = ?`;
    await pool.query(query, [endpoint]);
  }

  static async sendNotification(identifier, payload) {
    const query = `SELECT * FROM push_subscriptions WHERE identifier = ?`;
    const [subscriptions] = await pool.query(query, [identifier]);

    const sendPromises = subscriptions.map(async (sub) => {
      const pushSubscription = {
        endpoint: sub.endpoint,
        keys: {
          p256dh: sub.p256dh_key,
          auth: sub.auth,
        },
      };

      try {
        await webpush.sendNotification(pushSubscription, JSON.stringify(payload));
      } catch (error) {
        if (error.statusCode === 404 || error.statusCode === 410) {
          // Subscription expired or gk valid lg
          await this.removeSubscription(sub.endpoint);
        } else {
          console.error("Error sending push notification:", error);
        }
      }
    });

    await Promise.all(sendPromises);
  }
}

export default NotificationService;
