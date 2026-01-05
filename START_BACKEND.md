# 🚀 Start Backend Server - REQUIRED for Form Generation

## ⚠️ IMPORTANT: The backend must be running for AI form generation to work!

## Quick Start (3 Steps)

### Step 1: Create .env File

**Go to the `backend` folder and create a file named `.env`**

**Windows PowerShell:**
```powershell
cd backend
New-Item -Path .env -ItemType File
notepad .env
```

**Or manually:**
1. Open `backend` folder
2. Create a new file named `.env` (not `.env.txt`)
3. Paste this content:

```env
DEEPSEEK_API_KEY=sk-35d2f6897e2448c7b67b33a36243fa3d
DEEPSEEK_API_URL=https://api.deepseek.com/v1/chat/completions
DEEPSEEK_MODEL=deepseek-chat
PORT=3000
NODE_ENV=development
FRONTEND_URL=http://localhost:5173
```

4. **Save the file!**

### Step 2: Install Dependencies

```bash
cd backend
npm install
```

### Step 3: Start the Server

```bash
npm run dev
```

**You should see:**
```
🚀 Server running on http://localhost:3000
📝 API endpoint: http://localhost:3000/api/generate-form
✅ DeepSeek API key loaded
```

## ✅ Success!

Once you see the messages above, the backend is running. Now:

1. **Keep this terminal open** (backend must stay running)
2. **Open a NEW terminal** for the frontend
3. Go back to the dashboard and try generating a form again!

## 🔧 Troubleshooting

### "Cannot find module 'nodemon'"
```bash
cd backend
npm install nodemon --save-dev
```

### "Port 3000 already in use"
Change the port in `.env`:
```env
PORT=3001
```
Then update frontend to use port 3001 (or restart the other service using port 3000)

### "DEEPSEEK_API_KEY not found"
- Make sure `.env` file is in the `backend/` folder (not root folder)
- Check the file is named exactly `.env` (not `.env.txt`)
- Restart the server after creating `.env`

### Still not working?
1. Check backend terminal for error messages
2. Verify `.env` file exists and has the API key
3. Make sure you're in the `backend` folder when running commands

## 📝 You Need TWO Terminals Running:

**Terminal 1 - Backend (MUST BE RUNNING):**
```bash
cd backend
npm run dev
```

**Terminal 2 - Frontend:**
```bash
npm run dev
```

Both must be running at the same time! 🚀

