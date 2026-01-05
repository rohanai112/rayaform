# Quick Start: Backend Server

## ⚠️ The backend server must be running for form generation to work!

## Step 1: Create .env File

Navigate to the `backend` folder and create a file named `.env`:

**Windows:**
```bash
cd backend
notepad .env
```

**Mac/Linux:**
```bash
cd backend
nano .env
```

**Paste this content:**
```env
DEEPSEEK_API_KEY=sk-35d2f6897e2448c7b67b33a36243fa3d
DEEPSEEK_API_URL=https://api.deepseek.com/v1/chat/completions
DEEPSEEK_MODEL=deepseek-chat
PORT=3000
NODE_ENV=development
FRONTEND_URL=http://localhost:5173
```

**Save the file!**

## Step 2: Install Dependencies

```bash
cd backend
npm install
```

## Step 3: Start the Server

**Option A: Using npm (Recommended)**
```bash
npm run dev
```

**Option B: Using the batch file (Windows)**
```bash
start-backend.bat
```

**Option C: Using the shell script (Mac/Linux)**
```bash
chmod +x start-backend.sh
./start-backend.sh
```

## Step 4: Verify It's Working

You should see:
```
🚀 Server running on http://localhost:3000
📝 API endpoint: http://localhost:3000/api/generate-form
✅ DeepSeek API key loaded
```

## Step 5: Test the API

Open a new terminal and test:
```bash
curl http://localhost:3000/health
```

You should get: `{"status":"ok","message":"RayaForm API is running"}`

## Troubleshooting

### "Cannot find module" error
- Run `npm install` in the `backend` folder

### "Port 3000 already in use"
- Change `PORT=3001` in `.env` file
- Update frontend to use `http://localhost:3001`

### "DEEPSEEK_API_KEY not found"
- Make sure `.env` file exists in `backend/` folder
- Check the file has the correct API key
- Restart the server after creating `.env`

### "Failed to fetch" in browser
- Make sure backend is running
- Check backend console for errors
- Verify CORS is configured correctly

## Keep Both Servers Running

You need **TWO terminals**:

**Terminal 1 - Backend:**
```bash
cd backend
npm run dev
```

**Terminal 2 - Frontend:**
```bash
npm run dev
```

Now try generating a form again! 🚀

