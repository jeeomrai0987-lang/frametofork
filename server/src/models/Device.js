import mongoose from 'mongoose';
const schema = new mongoose.Schema({
  deviceId: { type: String, required: true, unique: true, index: true },
  name: { type: String, required: true },
  location: { type: String, default: 'Unspecified' },
  apiKeyHash: { type: String, required: true, select: false },
  status: { type: String, enum: ['online','offline'], default: 'offline' },
  lastSeen: Date,
  battery: { type: Number, default: 100 }
}, { timestamps: true });
export default mongoose.model('Device', schema);
