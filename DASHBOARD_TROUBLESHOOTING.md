# Dashboard Troubleshooting Guide

## Issue: Dashboard Not Showing

If the dashboard is not displaying, check the following:

### 1. Check Browser Console
Open browser DevTools (F12) and check for errors:
- Look for red error messages
- Check the Console tab
- Check the Network tab for failed requests

### 2. Verify Routes
Make sure you're accessing:
- `http://localhost:5173/dashboard` (not just `/dashboard`)

### 3. Check if Server is Running
```bash
# Frontend should be running on port 5173
npm run dev
```

### 4. Common Issues

**Issue: Blank white screen**
- Check browser console for JavaScript errors
- Verify all imports are correct
- Check if React Router is working

**Issue: Sidebar covering content**
- On mobile, click the hamburger menu (☰) to open/close sidebar
- On desktop, sidebar should be visible on the left

**Issue: "Cannot read property" errors**
- Check if all components are properly imported
- Verify `useNavigate` is imported in DashboardHome

### 5. Quick Fixes

**Clear browser cache:**
- Press Ctrl+Shift+R (Windows) or Cmd+Shift+R (Mac)
- Or open in incognito/private window

**Restart dev server:**
```bash
# Stop the server (Ctrl+C)
# Then restart
npm run dev
```

### 6. Verify Files Exist

Check these files exist:
- ✅ `src/pages/DashboardHome.tsx`
- ✅ `src/components/DashboardLayout.tsx`
- ✅ `src/App.tsx` (with routes configured)

### 7. Test Individual Components

Try accessing these URLs directly:
- `http://localhost:5173/` - Landing page (should work)
- `http://localhost:5173/dashboard` - Dashboard home
- `http://localhost:5173/dashboard/create` - Form builder
- `http://localhost:5173/dashboard/forms` - My forms
- `http://localhost:5173/dashboard/settings` - Settings

### 8. Check Network Tab

In browser DevTools → Network tab:
- Look for 404 errors (missing files)
- Check if CSS is loading
- Verify API calls are working (if backend is running)

### 9. Mobile vs Desktop

**On Mobile (< 1024px):**
- Sidebar is hidden by default
- Click hamburger menu (☰) to open
- Content should be full width

**On Desktop (≥ 1024px):**
- Sidebar visible on left (25% width)
- Main content on right (75% width)
- Grid layout: 12 columns (sidebar=3, content=9)

### 10. Still Not Working?

1. **Check terminal output** for build errors
2. **Verify Node.js version**: `node --version` (should be 16+)
3. **Reinstall dependencies**: 
   ```bash
   rm -rf node_modules package-lock.json
   npm install
   ```
4. **Check Tailwind CSS** is configured correctly
5. **Verify React Router** is installed: `npm list react-router-dom`

## Expected Behavior

When working correctly:
- ✅ Dashboard loads with sidebar on left (desktop)
- ✅ Top bar with "Back to Home" link
- ✅ AI prompt input box centered
- ✅ Stats cards in a grid (4 columns on desktop)
- ✅ Recent forms list below
- ✅ All navigation links work
- ✅ Mobile menu button works

## Contact

If issues persist, check:
1. Browser console errors
2. Terminal/build errors
3. Network requests failing
4. Component import errors

