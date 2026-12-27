import mongoose from 'mongoose';
const schema = new mongoose.Schema({
  deviceId: { type: String, required: true, index: true },
  temperature: { type: Number, required: true },
  humidity: { type: Number, required: true },
  ethylene: { type: Number, required: true },
  latitude: Number,
  longitude: Number,
  recordedAt: { type: Date, required: true },
  receivedAt: { type: Date, default: Date.now },
  alert: { type: Boolean, default: false },
  encryptedPayload: { type: String, select: false },
  ledgerHash: String
}, { timestamps: true });
schema.index({ deviceId: 1, recordedAt: -1 });
export default mongoose.model('Reading', schema);
