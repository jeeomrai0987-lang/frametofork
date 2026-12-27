import crypto from 'crypto';

const key = () => {
  const value = process.env.ENCRYPTION_KEY || '';
  if (Buffer.byteLength(value) !== 32) throw new Error('ENCRYPTION_KEY must be exactly 32 bytes');
  return Buffer.from(value);
};

export function encryptJSON(data) {
  const iv = crypto.randomBytes(12);
  const cipher = crypto.createCipheriv('aes-256-gcm', key(), iv);
  const encrypted = Buffer.concat([cipher.update(JSON.stringify(data), 'utf8'), cipher.final()]);
  return [iv.toString('hex'), cipher.getAuthTag().toString('hex'), encrypted.toString('hex')].join(':');
}

export function sha256(value) {
  return crypto.createHash('sha256').update(value).digest('hex');
}
