# 🚀 Deployment Guide: rayaformai.trendwiseai.com

This guide will help you deploy RayaForm AI to `rayaformai.trendwiseai.com`.

## 📋 Prerequisites

- Domain access: `trendwiseai.com` (for DNS configuration)
- GitHub account (for version control)
- Accounts on deployment platforms (see options below)

## 🏗️ Architecture

Your app has two parts:
1. **Frontend** (React + Vite) - Static site
2. **Backend** (Node.js + Express) - API server

## 🎯 Deployment Options

### Option 1: Vercel (Frontend) + Railway (Backend) - **Recommended**

**Why:** Easiest setup, free tier available, automatic deployments

### Option 2: Netlify (Frontend) + Render (Backend)

**Why:** Good free tier, easy domain setup

### Option 3: Your Own Server

**Why:** Full control, custom setup

---

## 🚀 Option 1: Vercel + Railway (Recommended)

### Step 1: Deploy Backend to Railway

1. **Sign up at Railway:**
   - Go to [railway.app](https://railway.app)
   - Sign up with GitHub

2. **Create New Project:**
   - Click "New Project"
   - Select "Deploy from GitHub repo"
   - Connect your repository
   - Select the repository

3. **Configure Backend:**
   - Railway will auto-detect Node.js
   - Set root directory: `backend`
   - Add environment variables:
     ```
     DEEPSEEK_API_KEY=sk-your-key-here
     DEEPSEEK_API_URL=https://api.deepseek.com/v1/chat/completions
     DEEPSEEK_MODEL=deepseek-chat
     PORT=3000
     NODE_ENV=production
     FRONTEND_URL=https://rayaformai.trendwiseai.com
     SUPABASE_URL=your-supabase-url (if using)
     SUPABASE_SERVICE_ROLE_KEY=your-key (if using)
     ```

4. **Get Backend URL:**
   - Railway will provide a URL like: `https://your-app.railway.app`
   - Copy this URL (you'll need it for frontend)

### Step 2: Deploy Frontend to Vercel

1. **Sign up at Vercel:**
   - Go to [vercel.com](https://vercel.com)
   - Sign up with GitHub

2. **Import Project:**
   - Click "Add New Project"
   - Import your GitHub repository
   - Framework Preset: **Vite**
   - Root Directory: `.` (root)

3. **Configure Environment Variables:**
   ```
   VITE_API_BASE_URL=https://your-app.railway.app
   ```

4. **Deploy:**
   - Click "Deploy"
   - Wait for build to complete

5. **Add Custom Domain:**
   - Go to Project Settings → Domains
   - Add: `rayaformai.trendwiseai.com`
   - Follow DNS instructions

### Step 3: Configure DNS

1. **Add CNAME Record:**
   - Go to your domain registrar (where you manage trendwiseai.com)
   - Add DNS record:
     - Type: `CNAME`
     - Name: `rayaformai`
     - Value: `cname.vercel-dns.com` (or what Vercel provides)
   - Save and wait 5-10 minutes for propagation

2. **Update Backend CORS:**
   - In Railway, update `FRONTEND_URL` to: `https://rayaformai.trendwiseai.com`
   - Redeploy backend

---

## 🚀 Option 2: Netlify + Render

### Step 1: Deploy Backend to Render

1. **Sign up at Render:**
   - Go to [render.com](https://render.com)
   - Sign up with GitHub

2. **Create Web Service:**
   - Click "New +" → "Web Service"
   - Connect your repository
   - Configure:
     - Name: `rayaform-backend`
     - Root Directory: `backend`
     - Environment: `Node`
     - Build Command: `npm install`
     - Start Command: `npm start`

3. **Add Environment Variables:**
   - Same as Railway (see above)

4. **Get Backend URL:**
   - Render provides: `https://rayaform-backend.onrender.com`

### Step 2: Deploy Frontend to Netlify

1. **Sign up at Netlify:**
   - Go to [netlify.com](https://netlify.com)
   - Sign up with GitHub

2. **Import Project:**
   - Click "Add new site" → "Import an existing project"
   - Connect repository
   - Build settings:
     - Build command: `npm run build`
     - Publish directory: `dist`

3. **Add Environment Variables:**
   ```
   VITE_API_BASE_URL=https://rayaform-backend.onrender.com
   ```

4. **Add Custom Domain:**
   - Site settings → Domain management
   - Add custom domain: `rayaformai.trendwiseai.com`
   - Follow DNS instructions

---

## 🖥️ Option 3: Your Own Server

### Requirements:
- VPS/Server (DigitalOcean, AWS, etc.)
- Node.js 18+ installed
- Nginx (for reverse proxy)
- Domain DNS access

### Step 1: Build Frontend

```bash
npm install
npm run build
# Output in dist/ folder
```

### Step 2: Setup Backend

```bash
cd backend
npm install
# Create .env file with production variables
npm start
```

### Step 3: Setup Nginx

Create `/etc/nginx/sites-available/rayaformai`:

```nginx
server {
    listen 80;
    server_name rayaformai.trendwiseai.com;

    # Frontend
    location / {
        root /var/www/rayaformai/dist;
        try_files $uri $uri/ /index.html;
    }

    # Backend API
    location /api {
        proxy_pass http://localhost:3000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_cache_bypass $http_upgrade;
    }

    location /health {
        proxy_pass http://localhost:3000;
    }
}
```

Enable site:
```bash
sudo ln -s /etc/nginx/sites-available/rayaformai /etc/nginx/sites-enabled/
sudo nginx -t
sudo systemctl reload nginx
```

### Step 4: Setup SSL (Let's Encrypt)

```bash
sudo apt install certbot python3-certbot-nginx
sudo certbot --nginx -d rayaformai.trendwiseai.com
```

---

## 🔧 Environment Variables Checklist

### Frontend (.env or platform settings):
```
VITE_API_BASE_URL=https://your-backend-url.com
```

### Backend (.env or platform settings):
```
DEEPSEEK_API_KEY=sk-your-key-here
DEEPSEEK_API_URL=https://api.deepseek.com/v1/chat/completions
DEEPSEEK_MODEL=deepseek-chat
PORT=3000
NODE_ENV=production
FRONTEND_URL=https://rayaformai.trendwiseai.com
SUPABASE_URL=your-url (optional)
SUPABASE_SERVICE_ROLE_KEY=your-key (optional)
```

---

## ✅ Post-Deployment Checklist

- [ ] Backend is accessible at `/health` endpoint
- [ ] Frontend loads without errors
- [ ] Form generation works
- [ ] CORS is configured correctly
- [ ] SSL certificate is active (HTTPS)
- [ ] Domain is properly configured
- [ ] Environment variables are set
- [ ] Error handling works in production

---

## 🐛 Troubleshooting

### "Cannot connect to backend"
- Check `VITE_API_BASE_URL` is set correctly
- Verify backend is running
- Check CORS settings in backend

### "CORS error"
- Update `FRONTEND_URL` in backend to match your domain
- Restart backend

### "Domain not working"
- Wait 10-15 minutes for DNS propagation
- Check DNS records are correct
- Verify SSL certificate is issued

### "Build fails"
- Check Node.js version (needs 18+)
- Verify all dependencies are in package.json
- Check build logs for specific errors

---

## 📞 Need Help?

If you encounter issues:
1. Check deployment platform logs
2. Verify environment variables
3. Test backend health endpoint
4. Check browser console for errors

---

## 🎉 Success!

Once deployed, your app will be live at:
**https://rayaformai.trendwiseai.com**

