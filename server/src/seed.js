import 'dotenv/config';
import bcrypt from 'bcryptjs';
import crypto from 'crypto';
import { connectDB } from './config/db.js';
import User from './models/User.js';
import Device from './models/Device.js';
import Reading from './models/Reading.js';
import LedgerEntry from './models/LedgerEntry.js';
import { appendLedger } from './services/ledger.js';
import { encryptJSON } from './utils/crypto.js';

await connectDB();
await Promise.all([User.deleteMany({}), Device.deleteMany({}), Reading.deleteMany({}), LedgerEntry.deleteMany({})]);
await User.create({ name: 'Farm2Fork Admin', email: 'admin@farm2fork.demo', password: await bcrypt.hash('Farm2Fork@123', 10) });
const apiKey = crypto.randomBytes(24).toString('hex');
await Device.create({ deviceId: 'F2F-NODE-001', name: 'Cold-chain Node 01', location: 'Ghaziabad Distribution Hub',
  apiKeyHash: crypto.createHash('sha256').update(apiKey).digest('hex'), status: 'online', lastSeen: new Date() });
for (let i = 11; i >= 0; i--) {
  const recordedAt = new Date(Date.now() - i * 10 * 60 * 1000);
  const payload = { deviceId: 'F2F-NODE-001', temperature: 3.5 + Math.random() * 2.5, humidity: 70 + Math.random() * 12,
    ethylene: 0.3 + Math.random() * 1.2, latitude: 28.6692, longitude: 77.4538, recordedAt };
  const reading = await Reading.create({ ...payload, alert: false, encryptedPayload: encryptJSON(payload) });
  const entry = await appendLedger(reading);
  reading.ledgerHash = entry.hash; await reading.save();
}
console.log('\\nDemo account: admin@farm2fork.demo / Farm2Fork@123');
console.log('Device ID: F2F-NODE-001');
console.log('DEVICE API KEY (copy to simulator/.env):', apiKey, '\\n');
process.exit(0);
