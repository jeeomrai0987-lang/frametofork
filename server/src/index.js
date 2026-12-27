import 'dotenv/config';
import express from 'express';
import cors from 'cors';
import helmet from 'helmet';
import morgan from 'morgan';
import { connectDB } from './config/db.js';
import authRoutes from './routes/auth.js';
import deviceRoutes from './routes/devices.js';
import ingestRoutes from './routes/ingest.js';
import readingRoutes from './routes/readings.js';
import ledgerRoutes from './routes/ledger.js';
import dashboardRoutes from './routes/dashboard.js';
import { startMqttSubscriber } from './services/mqtt.js';

const app = express();
app.use(helmet());
app.use(cors({ origin: process.env.CLIENT_ORIGIN?.split(',') || 'http://localhost:5173' }));
app.use(express.json({ limit: '100kb' }));
app.use(morgan('dev'));
app.get('/api/health', (_req, res) => res.json({ status: 'ok', service: 'Farm2Fork API' }));
app.use('/api/auth', authRoutes);
app.use('/api/devices', deviceRoutes);
app.use('/api/ingest', ingestRoutes);
app.use('/api/readings', readingRoutes);
app.use('/api/ledger', ledgerRoutes);
app.use('/api/dashboard', dashboardRoutes);
app.use((err, _req, res, _next) => {
  console.error(err);
  res.status(500).json({ message: 'Unexpected server error' });
});
const port = process.env.PORT || 5000;
connectDB().then(() => {
  app.listen(port, () => console.log(`Farm2Fork API listening on ${port}`));
  startMqttSubscriber();
}).catch(err => { console.error('Database connection failed', err); process.exit(1); });
