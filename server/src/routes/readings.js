import { Router } from 'express';
import Reading from '../models/Reading.js';
import { requireAuth } from '../middleware/auth.js';
const router = Router();
router.get('/', requireAuth, async (req, res) => {
  const limit = Math.min(Math.max(Number(req.query.limit) || 100, 1), 500);
  const filter = req.query.deviceId ? { deviceId: req.query.deviceId } : {};
  res.json(await Reading.find(filter).sort({ recordedAt: -1 }).limit(limit).select('-encryptedPayload'));
});
export default router;
