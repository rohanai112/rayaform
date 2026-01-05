# ⚡ Quick Deployment Guide

## Fastest Way: Vercel + Railway (15 minutes)

### 1. Deploy Backend (Railway) - 5 min

1. Go to [railway.app](https://railway.app) → Sign up with GitHub
2. Click "New Project" → "Deploy from GitHub repo"
3. Select your repository
4. In settings, set:
   - **Root Directory:** `backend`
   - **Start Command:** `npm start`
5. Add these environment variables:
   ```
   DEEPSEEK_API_KEY=sk-your-key
   PORT=3000
   NODE_ENV=production
   FRONTEND_URL=https://rayaformai.trendwiseai.com
   ```
6. Copy the Railway URL (e.g., `https://xxx.railway.app`)

### 2. Deploy Frontend (Vercel) - 5 min

1. Go to [vercel.com](https://vercel.com) → Sign up with GitHub
2. Click "Add New Project" → Import your repo
3. Framework: **Vite** (auto-detected)
4. Add environment variable:
   ```
   VITE_API_BASE_URL=https://xxx.railway.app
   ```
   (Use the Railway URL from step 1)
5. Click "Deploy"

### 3. Add Domain - 5 min

1. In Vercel dashboard → Your Project → Settings → Domains
2. Add: `rayaformai.trendwiseai.com`
3. Vercel will show DNS instructions
4. Go to your domain registrar (where you manage trendwiseai.com)
5. Add CNAME record:
   - Name: `rayaformai`
   - Value: `cname.vercel-dns.com` (or what Vercel shows)
6. Wait 5-10 minutes

### 4. Update Backend CORS

1. In Railway → Your Service → Variables
2. Update `FRONTEND_URL` to: `https://rayaformai.trendwiseai.com`
3. Railway will auto-redeploy

## ✅ Done!

Your site will be live at: **https://rayaformai.trendwiseai.com**

---

## 🔍 Verify It Works

1. Visit: `https://rayaformai.trendwiseai.com`
2. Try generating a form
3. Check browser console for errors (F12)

## 🐛 Issues?

- **CORS error?** → Update `FRONTEND_URL` in Railway
- **Domain not working?** → Wait 10-15 min for DNS
- **Build fails?** → Check environment variables

