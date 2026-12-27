import 'dotenv/config';
import axios from 'axios';

const api = process.env.API_URL || 'http://localhost:5000/api/ingest';
const deviceId = process.env.DEVICE_ID || 'F2F-NODE-001';
const key = process.env.DEVICE_API_KEY;
if (!key) { console.error('Set DEVICE_API_KEY in simulator/.env'); process.exit(1); }
const sleep = ms => new Promise(resolve => setTimeout(resolve, ms));
console.log(`Simulating ${deviceId}; sending sensor packets to ${api}`);
while (true) {
  const payload = {
    deviceId,
    temperature: Number((3.5 + Math.random() * 3.8).toFixed(2)),
    humidity: Number((68 + Math.random() * 20).toFixed(2)),
    ethylene: Number((0.2 + Math.random() * 2.2).toFixed(2)),
    latitude: Number(process.env.LATITUDE || 28.6692),
    longitude: Number(process.env.LONGITUDE || 77.4538),
    recordedAt: new Date().toISOString()
  };
  try {
    const { data } = await axios.post(api, payload, { headers: { 'x-device-key': key } });
    console.log(new Date().toLocaleTimeString(), '✓', payload.temperature+'°C', payload.humidity+'%', 'hash:', data.ledgerHash.slice(0,14)+'…');
  } catch (e) { console.error('Upload failed:', e.response?.data?.message || e.message); }
  await sleep(Number(process.env.INTERVAL_MS || 10000));
}
