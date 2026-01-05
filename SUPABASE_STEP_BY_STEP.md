# Supabase Setup - Step by Step Guide

## ✅ Step 1: Get Your Supabase Credentials

1. **Open your Supabase project** (you should be on the dashboard)
   
2. **Click on "Settings"** (gear icon) in the left sidebar

3. **Click on "API"** in the settings menu

4. **You'll see three important things:**
   - **Project URL** - Looks like: `https://abcdefghijklmnop.supabase.co`
   - **anon public** key - A long string starting with `eyJ...`
   - **service_role** key - Another long string starting with `eyJ...` (⚠️ Keep this secret!)

5. **Copy these values** - You'll need them in Step 3

---

## ✅ Step 2: Create Database Tables

1. **In your Supabase dashboard**, look at the left sidebar

2. **Click on "SQL Editor"** (it has a database icon)

3. **Click the "New Query" button** (top right, or you'll see a blank editor)

4. **Open the file** `backend/database/schema.sql` in your project folder
   - You can open it in any text editor (Notepad, VS Code, etc.)

5. **Copy ALL the text** from that file (Ctrl+A, then Ctrl+C)

6. **Paste it into the SQL Editor** in Supabase (Ctrl+V)

7. **Click the "Run" button** (or press Ctrl+Enter)
   - You should see a green success message: "Success. No rows returned"
   - This is normal! It means the tables were created successfully

8. **Verify the tables were created:**
   - Click on "Table Editor" in the left sidebar
   - You should see these tables:
     - `waitlist_signups`
     - `forms`
     - `form_submissions`
     - `users`

---

## ✅ Step 3: Add Environment Variables

### For Backend (Important!)

1. **Open the file** `backend/.env` in your project
   - If it doesn't exist, create a new file named `.env` in the `backend` folder

2. **Add these lines** (replace with YOUR values from Step 1):

```env
# Supabase Configuration
SUPABASE_URL=https://your-project-id.supabase.co
SUPABASE_SERVICE_ROLE_KEY=your-service-role-key-here

# Keep your existing variables (don't delete them!)
DEEPSEEK_API_KEY=sk-...
PORT=3000
NODE_ENV=development
```

**Important:**
- Replace `https://your-project-id.supabase.co` with your **Project URL** from Step 1
- Replace `your-service-role-key-here` with your **service_role** key from Step 1
- Keep all your existing variables (like DEEPSEEK_API_KEY)

### For Frontend (Optional - for future use)

1. **Open or create** `.env` file in the root folder (same level as `package.json`)

2. **Add these lines:**

```env
VITE_SUPABASE_URL=https://your-project-id.supabase.co
VITE_SUPABASE_ANON_KEY=your-anon-key-here
```

**Important:**
- Use the **anon public** key here (NOT the service_role key)
- This is safe to use in frontend code

---

## ✅ Step 4: Install Supabase Package

1. **Open your terminal/command prompt**

2. **Navigate to the backend folder:**
   ```bash
   cd backend
   ```

3. **Install the Supabase package:**
   ```bash
   npm install @supabase/supabase-js
   ```

4. **Wait for it to finish** - You should see "added 1 package"

---

## ✅ Step 5: Test the Connection

1. **Make sure your backend server is running:**
   ```bash
   cd backend
   npm run dev
   ```

2. **Look for this message:**
   ```
   ✅ Database: Supabase connected
   ```
   
   If you see this, you're all set! 🎉

3. **If you see a warning:**
   ```
   ⚠️  Database: Using in-memory storage (Supabase not configured)
   ```
   - Check that your `.env` file has the correct values
   - Make sure there are no extra spaces or quotes
   - Restart the server

---

## ✅ Step 6: Test Adding a Signup

1. **Keep your server running** (from Step 5)

2. **Open a new terminal window**

3. **Test the waitlist endpoint:**
   ```bash
   curl -X POST http://localhost:3000/api/waitlist/join -H "Content-Type: application/json" -d "{\"email\":\"test@example.com\",\"name\":\"Test User\"}"
   ```

   Or use a tool like Postman, or test from your frontend!

4. **Check your Supabase dashboard:**
   - Go to "Table Editor" → `waitlist_signups`
   - You should see the test signup you just created!

---

## 🎉 You're Done!

Your Supabase database is now connected and working! All waitlist signups will be saved to the database instead of memory.

---

## ❓ Troubleshooting

### "Supabase credentials not found"
- Make sure `SUPABASE_URL` and `SUPABASE_SERVICE_ROLE_KEY` are in `backend/.env`
- Check for typos or extra spaces
- Restart the server after adding variables

### "relation does not exist"
- Go back to Step 2 and make sure you ran the SQL schema
- Check that all tables appear in "Table Editor"

### "permission denied"
- Make sure you're using the **service_role** key (not anon key) in backend
- The service_role key bypasses security for server operations

### Can't find the SQL Editor
- Look for "SQL Editor" in the left sidebar
- It might be under "Database" or have a database icon

### Can't find Settings/API
- Click the gear icon (⚙️) at the bottom of the left sidebar
- Then click "API" in the settings menu

---

## 📸 Visual Guide Locations

**Supabase Dashboard Layout:**
```
Left Sidebar:
├── Home
├── Table Editor ← Check tables here
├── SQL Editor ← Run schema here
├── Authentication
├── Storage
└── Settings (⚙️) ← Get API keys here
    └── API ← Your credentials are here
```

---

## 🆘 Need Help?

If you get stuck:
1. Check the error message in your terminal
2. Verify all steps were completed
3. Make sure your Supabase project is active (not paused)
4. Check that you copied the keys correctly (no extra spaces)

Good luck! 🚀

