import { Router } from 'express';
import Device from '../models/Device.js';
import Reading from '../models/Reading.js';
import LedgerEntry from '../models/LedgerEntry.js';
import { requireAuth } from '../middleware/auth.js';
const router = Router();
router.get('/summary', requireAuth, async (_req, res) => {
  const [devices, totalReadings, alerts, latest, ledgerCount] = await Promise.all([
    Device.find().select('-apiKeyHash').lean(), Reading.countDocuments(),
    Reading.countDocuments({ alert: true }), Reading.findOne().sort({ recordedAt: -1 }).select('-encryptedPayload').lean(),
    LedgerEntry.countDocuments()
  ]);
  res.json({ totalDevices: devices.length, onlineDevices: devices.filter(d => d.status === 'online' && d.lastSeen && Date.now() - new Date(d.lastSeen).getTime() < 120000).length,
    totalReadings, alerts, ledgerCount, latest, devices });
});
export default router;
