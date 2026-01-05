# Quick Fix Guide - "Failed to generate form" Error

## ✅ Frontend Error Handling Improved

I've updated the frontend to provide better error messages. Now you'll see specific error details instead of a generic message.

## 🔍 Common Issues & Solutions

### 1. Backend Server Not Running

**Error:** "Cannot connect to backend server"

**Solution:**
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

### 2. API Key Issues

**Error:** "API key is invalid or expired"

**Solution:**
1. Check `backend/.env` file exists
2. Verify API key starts with `sk-`
3. Get a new key from: https://platform.deepseek.com/api_keys
4. Update `backend/.env`:
   ```
   DEEPSEEK_API_KEY=sk-your-new-key-here
   PORT=3000
   ```
5. Restart backend server

### 3. Rate Limit Exceeded

**Error:** "Rate limit exceeded"

**Solution:**
- Wait 1-2 minutes
- Try again
- Consider upgrading your DeepSeek plan if this happens frequently

### 4. Network/CORS Issues

**Error:** "Failed to fetch" or "NetworkError"

**Solutions:**
- Check if backend is running on port 3000
- Check browser console for CORS errors
- Verify firewall isn't blocking localhost:3000
- Try accessing: http://localhost:3000/health (should return `{"status":"ok"}`)

## 🧪 Testing Steps

1. **Check Backend Health:**
   ```bash
   curl http://localhost:3000/health
   ```
   Should return: `{"status":"ok"}`

2. **Test API Directly:**
   ```bash
   curl -X POST http://localhost:3000/api/generate-form \
     -H "Content-Type: application/json" \
     -d '{"prompt": "Create a contact form"}'
   ```

3. **Check Browser Console:**
   - Open DevTools (F12)
   - Go to Console tab
   - Look for error messages
   - Check Network tab for failed requests

4. **Check Backend Console:**
   - Look for detailed logs:
     - 📝 Received prompt
     - 🔑 API Key present
     - 🤖 Calling DeepSeek API
     - 📡 DeepSeek Response Status
     - ✅ or ❌ messages

## 📋 Debug Checklist

- [ ] Backend server is running (`npm run dev` in backend folder)
- [ ] Backend shows "✅ API Key: Loaded" on startup
- [ ] `.env` file exists in `backend/` directory
- [ ] API key in `.env` starts with `sk-`
- [ ] Port 3000 is not used by another application
- [ ] Frontend can reach http://localhost:3000/health
- [ ] Browser console shows no CORS errors
- [ ] DeepSeek API key is valid (check at platform.deepseek.com)

## 🆘 Still Not Working?

1. **Check Backend Logs:**
   - Look at the terminal where backend is running
   - Check for error messages
   - Look for "❌" symbols indicating errors

2. **Check Frontend Console:**
   - Open browser DevTools (F12)
   - Check Console for errors
   - Check Network tab for the API request
   - Look at the response status and body

3. **Verify API Key:**
   - Go to: https://platform.deepseek.com/api_keys
   - Make sure key is active
   - Copy exact key (no spaces, no quotes)

4. **Test with Simple Request:**
   - Use a simple prompt: "Create a form with name and email"
   - Check if backend receives the request
   - Check backend logs for DeepSeek API response

## 💡 Improved Error Messages

The frontend now shows:
- ✅ Specific error types (network, API, authentication)
- ✅ Helpful instructions for each error
- ✅ Backend connection status
- ✅ API key validation status

Check the error message in the chat - it will tell you exactly what's wrong!

