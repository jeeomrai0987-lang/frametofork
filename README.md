# Farm2Fork Traceability (MERN)

A runnable MERN-stack prototype for low-cost farm-to-fork environmental traceability.

## What is included
- React + Vite dashboard with live summary, device status, sensor readings and ledger verification.
- Express + MongoDB API with JWT authentication.
- Device ingestion endpoint authenticated by a per-device API key.
- Append-only, hash-chained traceability ledger. Every reading is linked to the previous entry; the API can verify the chain.
- AES-256-GCM encryption helper for locally protecting sensor payloads before ledger persistence.
- Optional MQTT subscriber (MQTT.js) for devices/gateways publishing to `farm2fork/readings`.
- Sensor simulator so the project works without physical hardware.
- Docker Compose for MongoDB and the application services.

> Prototype boundary: this software demonstrates the data and application layer. It does not itself provide certified tamper-proof hardware, solar/thermal energy harvesting, cellular connectivity, or a production blockchain network. The hash-chain ledger is stored in MongoDB and is not equivalent to an independently replicated public blockchain. For production, anchor periodic ledger roots to a permissioned/public chain and use secure-element hardware, signed firmware, calibrated sensors, and a rugged enclosure.

## Requirements
- Node.js 18+
- MongoDB 6+ (local or Atlas)

## Quick start

### 1. Backend
```bash
cd server
cp .env.example .env
npm install
npm run seed
npm run dev
```
API runs at `http://localhost:5000`.

### 2. Frontend
In a second terminal:
```bash
cd client
npm install
npm run dev
```
Open `http://localhost:5173`.

Demo login:
- Email: `admin@farm2fork.demo`
- Password: `Farm2Fork@123`

The seed script creates a demo user, one device, and sample readings.

### 3. Simulate an IoT node
After seeding, copy the device API key printed by the seed script into `simulator/.env` as `DEVICE_API_KEY`, then:
```bash
cd simulator
npm install
npm start
```
The simulator posts temperature, humidity and ethylene readings every 10 seconds.

### 4. Optional MQTT
Set `MQTT_URL` in `server/.env`, start the backend, and publish JSON messages to:
`farm2fork/readings`

Example payload:
```json
{
  "deviceId": "F2F-NODE-001",
  "temperature": 4.2,
  "humidity": 78,
  "ethylene": 0.8,
  "latitude": 28.6139,
  "longitude": 77.209,
  "recordedAt": "2026-12-27T09:30:00.000Z"
}
```
The MQTT subscriber expects `deviceId` and `apiKey` fields too, unless you adapt the gateway authentication to certificate-based MQTT auth.

## API overview
- `POST /api/auth/login` - login, returns JWT
- `GET /api/auth/me` - current user
- `GET /api/dashboard/summary` - dashboard counts and latest metrics
- `GET /api/devices` - list devices
- `POST /api/devices` - register a device (JWT)
- `GET /api/readings?deviceId=...&limit=100` - readings
- `POST /api/ingest` - device reading ingestion (header `x-device-key`)
- `GET /api/ledger?limit=100` - ledger entries
- `GET /api/ledger/verify` - verify hash chain

## Environment
See `server/.env.example`. Generate strong secrets for deployment. Never commit `.env`.

## Suggested hardware integration
ESP32/ESP32-C3 + calibrated temperature/humidity sensor + ethylene sensor module + secure element, battery/solar charge controller, local flash queue, and LTE-M/NB-IoT/LoRaWAN gateway. The device should sign each record and maintain a monotonic counter. This prototype accepts gateway uploads; adapt `/api/ingest` to verify device signatures and replay protection before field deployment.
