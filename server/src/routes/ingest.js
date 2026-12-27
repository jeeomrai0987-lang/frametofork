import { Router } from 'express';
import crypto from 'crypto';
import Device from '../models/Device.js';
import Reading from '../models/Reading.js';
import { encryptJSON } from '../utils/crypto.js';
import { appendLedger } from '../services/ledger.js';
const router = Router();

router.post('/', async (req, res) => {
  try {
    const { deviceId, temperature, humidity, ethylene, latitude, longitude, recordedAt } = req.body;
    const apiKey = req.headers['x-device-key'] || req.body.apiKey;
    if (!deviceId || !apiKey) return res.status(401).json({ message: 'Device credentials required' });
    const device = await Device.findOne({ deviceId }).select('+apiKeyHash');
    const suppliedHash = crypto.createHash('sha256').update(String(apiKey)).digest('hex');
    if (!device || suppliedHash !== device.apiKeyHash) return res.status(401).json({ message: 'Invalid device credentials' });

    const values = [temperature, humidity, ethylene].map(Number);
    if (values.some(v => !Number.isFinite(v))) return res.status(400).json({ message: 'temperature, humidity and ethylene must be numbers' });
    if (values[1] < 0 || values[1] > 100) return res.status(400).json({ message: 'humidity must be between 0 and 100' });
    const timestamp = recordedAt ? new Date(recordedAt) : new Date();
    if (Number.isNaN(timestamp.getTime())) return res.status(400).json({ message: 'Invalid recordedAt timestamp' });

    const payload = { deviceId, temperature: values[0], humidity: values[1], ethylene: values[2], latitude, longitude, recordedAt: timestamp };
    const reading = await Reading.create({
      ...payload, alert: values[0] > 8 || values[0] < 0 || values[1] > 90 || values[2] > 5,
      encryptedPayload: encryptJSON(payload)
    });
    const ledger = await appendLedger(reading);
    reading.ledgerHash = ledger.hash;
    await reading.save();
    device.status = 'online'; device.lastSeen = new Date(); await device.save();
    res.status(201).json({ message: 'Reading secured and recorded', readingId: reading._id, ledgerHash: ledger.hash });
  } catch (e) {
    console.error(e);
    res.status(500).json({ message: 'Ingestion failed', detail: e.message });
  }
});
export default router;
