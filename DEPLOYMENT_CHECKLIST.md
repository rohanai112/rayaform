# ✅ Deployment Checklist

Use this checklist to ensure everything is set up correctly.

## Pre-Deployment

- [ ] Code is committed to GitHub
- [ ] All environment variables documented
- [ ] Backend `.env` file has production values
- [ ] Tested locally that build works: `npm run build`

## Backend Deployment

- [ ] Backend deployed to Railway/Render/Your Server
- [ ] Environment variables set:
  - [ ] `DEEPSEEK_API_KEY`
  - [ ] `PORT=3000` (or platform default)
  - [ ] `NODE_ENV=production`
  - [ ] `FRONTEND_URL=https://rayaformai.trendwiseai.com`
- [ ] Backend health check works: `https://your-backend-url.com/health`
- [ ] Backend URL copied (needed for frontend)

## Frontend Deployment

- [ ] Frontend deployed to Vercel/Netlify
- [ ] Environment variable set:
  - [ ] `VITE_API_BASE_URL=https://your-backend-url.com`
- [ ] Build completed successfully
- [ ] Frontend URL accessible

## Domain Configuration

- [ ] DNS CNAME record added:
  - Name: `rayaformai`
  - Value: `cname.vercel-dns.com` (or platform-provided)
- [ ] Domain verified in deployment platform
- [ ] SSL certificate issued (automatic on Vercel/Netlify)
- [ ] Domain accessible: `https://rayaformai.trendwiseai.com`

## Testing

- [ ] Site loads at `https://rayaformai.trendwiseai.com`
- [ ] No console errors (F12 → Console)
- [ ] Form generation works
- [ ] API calls succeed (check Network tab)
- [ ] No CORS errors
- [ ] Mobile responsive (test on phone)

## Post-Deployment

- [ ] Update backend `FRONTEND_URL` to production domain
- [ ] Test all features:
  - [ ] Form generation
  - [ ] Form preview
  - [ ] Waitlist (if implemented)
- [ ] Monitor error logs
- [ ] Set up monitoring/alerts (optional)

## Security

- [ ] API keys not exposed in frontend code
- [ ] `.env` files not committed to git
- [ ] HTTPS enabled (automatic on Vercel/Netlify)
- [ ] CORS configured correctly

---

## 🎯 Quick Test Commands

```bash
# Test backend
curl https://your-backend-url.com/health

# Test frontend
curl https://rayaformai.trendwiseai.com

# Test API
curl -X POST https://your-backend-url.com/api/generate-form \
  -H "Content-Type: application/json" \
  -d '{"prompt":"test form"}'
```

---

## 📝 Notes

- DNS propagation can take 5-15 minutes
- SSL certificates are automatic on Vercel/Netlify
- Railway/Render may take 1-2 minutes to start
- Check platform logs if something fails

