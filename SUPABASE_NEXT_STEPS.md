# ✅ Supabase Setup - Next Steps

## ✅ Completed:
- [x] Supabase project created
- [x] Credentials added to `.env` file
- [x] Database schema run successfully

## 🔄 Next Steps:

### Step 1: Install Dependencies

**Option A: Use the batch file (Easiest)**
1. Double-click: `backend/install-supabase.bat`
2. Wait for it to finish

**Option B: Manual Command**
1. Open Command Prompt (not PowerShell)
2. Run:
   ```cmd
   cd "C:\Users\Rohan\Documents\Raya form\backend"
   npm install
   ```

### Step 2: Test the Connection

**Option A: Use the test batch file**
1. Double-click: `backend/test-supabase-connection.bat`
2. Look for: `✅ Database: Supabase connected`

**Option B: Manual Command**
1. Open Command Prompt
2. Run:
   ```cmd
   cd "C:\Users\Rohan\Documents\Raya form\backend"
   npm run dev
   ```

### Step 3: Verify It Works

When the server starts, you should see:
```
🚀 Server: http://localhost:3000
📝 API: http://localhost:3000/api/generate-form
✅ Database: Supabase connected
✅ API Key format looks valid
```

If you see `✅ Database: Supabase connected`, you're all set! 🎉

### Step 4: Test Adding a Signup

1. Keep the server running
2. Open your browser and go to: http://localhost:5173
3. Try joining the waitlist from the landing page
4. Check your Supabase dashboard:
   - Go to **Table Editor** → `waitlist_signups`
   - You should see the signup!

---

## ❓ Troubleshooting

### If you see: "⚠️ Database: Using in-memory storage"
- Check that `SUPABASE_URL` and `SUPABASE_SERVICE_ROLE_KEY` are in `backend/.env`
- Make sure there are no extra spaces or quotes
- Restart the server

### If you see: "Cannot find module '@supabase/supabase-js'"
- Run: `npm install` in the backend folder
- Make sure you're in the `backend` directory

### If the server won't start
- Check that Node.js is installed: `node --version`
- Make sure you're in the `backend` folder
- Check for error messages in the console

---

## 🎉 Success!

Once you see `✅ Database: Supabase connected`, your waitlist signups will be saved to the database instead of memory!

