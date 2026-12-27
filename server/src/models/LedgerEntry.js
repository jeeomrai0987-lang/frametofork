import mongoose from 'mongoose';
const schema = new mongoose.Schema({
  sequence: { type: Number, required: true, unique: true },
  recordId: { type: mongoose.Schema.Types.ObjectId, required: true },
  deviceId: { type: String, required: true },
  recordedAt: { type: Date, required: true },
  payloadHash: { type: String, required: true },
  previousHash: { type: String, required: true },
  hash: { type: String, required: true, unique: true },
  algorithm: { type: String, default: 'SHA-256 hash chain' }
}, { timestamps: true });
export default mongoose.model('LedgerEntry', schema);
