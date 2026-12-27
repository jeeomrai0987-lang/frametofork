import { Router } from 'express';
import crypto from 'crypto';
import Device from '../models/Device.js';
import { requireAuth } from '../middleware/auth.js';
const router = Router();

router.get('/', requireAuth, async (_req, res) => {
  const devices = await Device.find().select('-apiKeyHash').sort({ createdAt: -1 });
  res.json(devices);
});
router.post('/', requireAuth, async (req, res) => {
  const { deviceId, name, location } = req.body;
  if (!deviceId || !name) return res.status(400).json({ message: 'deviceId and name are required' });
  const apiKey = crypto.randomBytes(24).toString('hex');
  try {
    const device = await Device.create({
      deviceId, name, location, apiKeyHash: crypto.createHash('sha256').update(apiKey).digest('hex')
    });
    res.status(201).json({ device: { deviceId: device.deviceId, name: device.name, location: device.location }, apiKey });
  } catch (e) {
    res.status(400).json({ message: e.code === 11000 ? 'Device ID already exists' : e.message });
  }
});
export default router;
