# Supabase Quick Start Guide

## 🚀 Quick Setup (5 minutes)

### 1. Create Supabase Project
- Go to [supabase.com](https://supabase.com) and create a new project
- Wait 2-3 minutes for setup

### 2. Get Your Keys
- Go to **Settings** → **API** in your Supabase dashboard
- Copy:
  - **Project URL** (e.g., `https://xxxxx.supabase.co`)
  - **Service Role Key** (for backend - keep secret!)
  - **Anon Key** (for frontend)

### 3. Run Database Schema
- In Supabase dashboard, go to **SQL Editor**
- Click "New Query"
- Copy entire contents of `backend/database/schema.sql`
- Paste and click "Run"

### 4. Add Environment Variables

**Backend** (`backend/.env`):
```env
SUPABASE_URL=https://xxxxx.supabase.co
SUPABASE_SERVICE_ROLE_KEY=your-service-role-key
```

**Frontend** (root `.env`):
```env
VITE_SUPABASE_URL=https://xxxxx.supabase.co
VITE_SUPABASE_ANON_KEY=your-anon-key
```

### 5. Install & Run
```bash
cd backend
npm install
npm run dev
```

You should see: `✅ Database: Supabase connected`

### 6. Test It!
```bash
curl -X POST http://localhost:3000/api/waitlist/join \
  -H "Content-Type: application/json" \
  -d '{"email":"test@example.com","name":"Test User"}'
```

Check your Supabase dashboard → Table Editor → `waitlist_signups` to see the data!

## 📚 Full Documentation
See `backend/SUPABASE_SETUP.md` for detailed instructions.

