# Farm2Fork Traceability (Serverpod + Flutter)

Full-stack port of `Farm2Fork_Traceability_MERN` built for **Serverpod Cloud** (Dart backend + managed PostgreSQL + hosted Flutter web app).

## What is included
- **Serverpod backend** (`farm2fork_server`):
  - Models (`.spy.yaml`): `F2fUser`, `Device`, `Reading`, `LedgerEntry`, plus DTOs (`UserDto`, `AuthResponse`, `DashboardSummary`, `DeviceCreateResult`, `IngestResult`, `LedgerVerification`, `SeedResult`) and `ApiException`.
  - Pure-Dart `CryptoService`: SHA-256 hashing, AES-256-GCM sensor payload encryption (`iv:tag:cipher`), PBKDF2-HMAC-SHA256 salted password hashing, and 12h HS256 JWT tokens.
  - Append-only SHA-256 hash-chain `LedgerService` (`GENESIS` -> `#1` -> `#2` -> ...).
  - RPC endpoints: `auth`, `dashboard`, `device`, `ingest`, `reading`, `ledger`, `seed`.
  - REST compatibility routes:
    - `GET /api/health`
    - `POST /api/ingest` (accepts `x-device-key` header or `apiKey` JSON field — works with `../simulator/index.js` and ESP32 gateways!)
  - Automatic idempotent demo seeding on first login (`admin@farm2fork.demo` / `Farm2Fork@123`, device `F2F-NODE-001`, 12 hash-chained readings).
- **Flutter app** (`farm2fork_flutter`):
  - Dark emerald dashboard matching the original React UI: Login, Overview (4 KPI cards, smooth dual-series `TelemetryChart`, latest snapshot, events table), IoT Devices (register dialog showing API key once), Ledger Explorer (chain verification banner + full hash trail).
  - Hosted directly at `/` by Serverpod's web server once built into `farm2fork_server/web/app`.

## Deploy to Serverpod Cloud

1. **Add Dart's global bin directory to your PATH** (if `scloud` or `serverpod` isn't found):
   ```powershell
   $env:Path += ";$env:LOCALAPPDATA\Pub\Cache\bin"
   ```
2. **Sign up** at `https://serverpod.dev/to/hackheist-console` (30-day free trial).
3. **Log in and launch** from `farm2fork/farm2fork_server`:
   The Flutter web dashboard is already pre-built in `farm2fork_server/web/app/` and whitelisted via `.scloudignore`. Deploy with:
   ```powershell
   cd "d:\B_downloads\project infinty\Farm2Fork_Traceability_MERN\farm2fork\farm2fork_server"
   scloud auth login
   scloud launch --no-pre-deploy-scripts
   ```
   *(If you edit the Flutter app later on this Windows machine, rebuild using the 8.3 short path to avoid the Dart `build_hooks` space-in-path bug:)*
   ```powershell
   $env:PUB_CACHE = "C:\Users\OMJEER~1\AppData\Local\Pub\Cache"
   cd ..\farm2fork_flutter
   C:\Users\OMJEER~1\flutter\bin\flutter.bat build web --no-pub --base-href /
   Remove-Item -Recurse -Force ..\farm2fork_server\web\app
   Copy-Item -Recurse -Force build\web ..\farm2fork_server\web\app
   cd ..\farm2fork_server
   ```
   (Optional) set explicit secrets for JWT signing and AES-256-GCM encryption:
   ```powershell
   scloud secret set jwtSecret "<long-random-secret>"
   scloud secret set encryptionKey "<32-char-random-key>"
   ```
   *(If omitted, the server derives deployment-unique keys from Serverpod's built-in `serviceSecret` so your first launch works out of the box.)*
4. **Deploy future updates**:
   ```powershell
   scloud deploy --no-pre-deploy-scripts
   ```
5. **Check live logs & status**:
   ```powershell
   scloud status
   scloud log
   ```

## Demo Login
- Email: `admin@farm2fork.demo`
- Password: `Farm2Fork@123`

## Connecting the IoT Simulator
After registering a device in the dashboard (to get its `apiKey`), run from `../simulator`:
```powershell
$env:API_URL="https://<your-serverpod-web-url>/api/ingest"
$env:DEVICE_ID="F2F-NODE-002"
$env:DEVICE_API_KEY="<key-from-dashboard>"
npm start
```
