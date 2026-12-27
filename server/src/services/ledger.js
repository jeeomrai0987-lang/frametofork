import LedgerEntry from '../models/LedgerEntry.js';
import { sha256 } from '../utils/crypto.js';

export async function appendLedger(reading) {
  const last = await LedgerEntry.findOne().sort({ sequence: -1 });
  const sequence = last ? last.sequence + 1 : 1;
  const previousHash = last?.hash || 'GENESIS';
  const canonical = JSON.stringify({
    deviceId: reading.deviceId,
    temperature: reading.temperature,
    humidity: reading.humidity,
    ethylene: reading.ethylene,
    latitude: reading.latitude ?? null,
    longitude: reading.longitude ?? null,
    recordedAt: new Date(reading.recordedAt).toISOString()
  });
  const payloadHash = sha256(canonical);
  const hash = sha256(`${sequence}|${previousHash}|${payloadHash}`);
  const entry = await LedgerEntry.create({
    sequence, recordId: reading._id, deviceId: reading.deviceId,
    recordedAt: reading.recordedAt, payloadHash, previousHash, hash
  });
  return entry;
}

export async function verifyLedger() {
  const entries = await LedgerEntry.find().sort({ sequence: 1 }).lean();
  let previousHash = 'GENESIS';
  for (let i = 0; i < entries.length; i++) {
    const e = entries[i];
    const expected = sha256(`${e.sequence}|${previousHash}|${e.payloadHash}`);
    if (e.sequence !== i + 1 || e.previousHash !== previousHash || e.hash !== expected) {
      return { valid: false, checked: i + 1, brokenAt: e.sequence, total: entries.length };
    }
    previousHash = e.hash;
  }
  return { valid: true, checked: entries.length, total: entries.length, latestHash: previousHash };
}
