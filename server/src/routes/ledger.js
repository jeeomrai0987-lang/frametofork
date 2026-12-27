import { Router } from 'express';
import LedgerEntry from '../models/LedgerEntry.js';
import { verifyLedger } from '../services/ledger.js';
import { requireAuth } from '../middleware/auth.js';
const router = Router();
router.get('/', requireAuth, async (req, res) => {
  const limit = Math.min(Math.max(Number(req.query.limit) || 100, 1), 500);
  res.json(await LedgerEntry.find().sort({ sequence: -1 }).limit(limit));
});
router.get('/verify', requireAuth, async (_req, res) => res.json(await verifyLedger()));
export default router;
