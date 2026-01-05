# Backend Connection Fix

## Issue
"Cannot connect to backend server. Please check if the server is running on port 3000."

## Root Cause Analysis

The error appears when:
1. Backend server is not running
2. Backend is running on a different port
3. CORS is blocking the request
4. Network error occurs during request

## Fixes Applied

### 1. Health Check Verification
- Added `checkBackendHealth()` function that verifies backend is actually unreachable
- Only shows "Server not reachable" error if health check fails
- Prevents false positive connection errors

### 2. Improved CORS Configuration
- Updated CORS to explicitly allow frontend URL
- Added credentials support
- Uses `FRONTEND_URL` from environment or defaults to `http://localhost:5173`

### 3. Better Error Detection
- Verifies backend health before showing connection error
- Distinguishes between real network errors and other failures
- Prevents duplicate error messages

### 4. Connection Verification on Mount
- Checks backend connection when component loads
- Logs connection status to console
- Helps identify if backend is running

## How to Verify Backend is Running

### Step 1: Check if Backend is Running

Open a terminal and run:
```bash
curl http://localhost:3000/health
```

Expected response:
```json
{"status":"ok"}
```

If you get an error, the backend is not running.

### Step 2: Start Backend Server

```bash
cd backend
npm run dev
```

You should see:
```
🚀 Server: http://localhost:3000
📝 API: http://localhost:3000/api/generate-form
✅ API Key: Loaded
```

### Step 3: Verify Frontend Can Connect

1. Open browser console (F12)
2. Look for: `[DEBUG] ✅ Backend is reachable`
3. If you see: `[DEBUG] ⚠️ Backend is not reachable` → Backend is not running

## Troubleshooting

### Backend Not Starting

1. Check if port 3000 is in use:
   ```bash
   netstat -ano | findstr :3000
   ```

2. Check if .env file exists in `backend/` folder

3. Verify .env has DEEPSEEK_API_KEY:
   ```bash
   cd backend
   type .env
   ```

### CORS Errors

If you see CORS errors in console:
1. Check `FRONTEND_URL` in backend `.env` matches your frontend URL
2. Default is `http://localhost:5173` (Vite default)
3. If using different port, update `.env`:
   ```
   FRONTEND_URL=http://localhost:YOUR_PORT
   ```

### Port Mismatch

If frontend is calling wrong port:
1. Check `VITE_API_BASE_URL` in frontend `.env` (if exists)
2. Default is `http://localhost:3000`
3. Update if backend runs on different port

## Testing Connection

Run this in browser console:
```javascript
fetch('http://localhost:3000/health')
  .then(r => r.json())
  .then(console.log)
  .catch(console.error)
```

If successful, you'll see: `{status: "ok"}`
If failed, backend is not running.



