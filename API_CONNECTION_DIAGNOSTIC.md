# API Connection & Form Generation Diagnostic

## Enhanced Logging Added

Comprehensive logging has been added at every step to identify the exact root cause.

## How to Diagnose

### Step 1: Open Browser Console (F12 → Console)
### Step 2: Open Backend Terminal (where server.js is running)
### Step 3: Submit a form prompt
### Step 4: Follow the logs in sequence

## What to Look For

### ✅ Frontend Request (Browser Console)

**Look for these logs:**
```
[DEBUG STEP 1] handleSendMessage called with: <your prompt>
[DEBUG STEP 2] Prompt being sent: <your prompt>
[DEBUG STEP 2] Full endpoint URL: http://localhost:3000/api/generate-form
[DEBUG STEP 2] Request payload: { "prompt": "..." }
```

**If missing:**
- Input not captured → Check MessageInput component
- Handler not firing → Check event binding

### ✅ Backend Reception (Backend Terminal)

**Look for these logs:**
```
[DEBUG BACKEND STEP 1] ========== NEW REQUEST ==========
[DEBUG BACKEND STEP 1] Extracted prompt: <your prompt>
[DEBUG BACKEND STEP 1] Prompt first 100 chars: <prompt preview>
```

**If missing:**
- Backend not receiving requests → Check if server is running
- CORS blocking → Check CORS configuration
- Wrong endpoint → Check API URL

### ✅ AI API Call (Backend Terminal)

**Look for these logs:**
```
[DEBUG BACKEND STEP 2] Calling DeepSeek API...
[DEBUG BACKEND STEP 2] Prompt being sent to AI: <prompt>
[DEBUG BACKEND STEP 2] DeepSeek request payload: {...}
[DEBUG BACKEND STEP 2] DeepSeek response received
[DEBUG BACKEND STEP 2] Raw AI content: <AI response>
```

**If missing:**
- AI API not being called → Check API key
- Request failing → Check DeepSeek API status

### ✅ Form Parsing (Backend Terminal)

**Look for these logs:**
```
[DEBUG BACKEND STEP 2] JSON parsed successfully
[DEBUG BACKEND STEP 2] parsed.form exists: true
[DEBUG BACKEND STEP 3] Form title: <form title>
[DEBUG BACKEND STEP 3] Form fields count: <number>
```

**If missing:**
- JSON parse error → AI returned invalid JSON
- No form in response → AI response structure issue

### ✅ Backend Response (Backend Terminal)

**Look for these logs:**
```
[DEBUG BACKEND STEP 4] Sending response to frontend
[DEBUG BACKEND STEP 4] Response payload: { success: true, data: { form: {...} } }
```

**Check:**
- Response structure matches: `{ success: true, data: { form: {...} } }`
- Form object has `title` and `fields` array

### ✅ Frontend Response (Browser Console)

**Look for these logs:**
```
[DEBUG STEP 3] Raw backend response: <full JSON>
[DEBUG STEP 3] data.data?.form: <form object>
[DEBUG STEP 4] formData.fields length: <number>
[DEBUG STEP 5] ========== FORM GENERATED ==========
[DEBUG STEP 5] Form Title: <title>
[DEBUG STEP 5] Form Fields: <field labels>
```

**If missing:**
- Response not received → Network error
- formData is null → Response structure mismatch
- No fields → Form validation failed

### ✅ State Update (Browser Console)

**Look for these logs:**
```
[DEBUG STEP 5] Setting currentForm state...
[DEBUG STATE] currentForm changed: <form object>
[DEBUG STATE] currentForm?.fields.length: <number>
```

**If missing:**
- State not updating → React state issue
- Form not in state → setCurrentForm not called

### ✅ Preview Render (Browser Console)

**Look for these logs:**
```
[DEBUG STEP 7] Rendering preview
[DEBUG STEP 7] currentForm exists: true
[DEBUG STEP 7] currentForm.fields.length: <number>
```

**If missing:**
- Preview not rendering → Conditional rendering issue
- currentForm is null → State not set

## Common Issues & Solutions

### Issue 1: Same Form for Different Prompts

**Symptoms:** Different prompts return identical forms

**Check:**
1. Backend logs - Is prompt unique? (`[DEBUG BACKEND STEP 1] Extracted prompt`)
2. AI response - Is AI generating different content? (`[DEBUG BACKEND STEP 2] Raw AI content`)
3. Temperature - Is it set to 0.8? (Increased variation)

**Fix:**
- Verify prompt is being sent correctly
- Check AI is receiving unique prompts
- Ensure temperature is 0.8 (not 0)

### Issue 2: Form Not Generating

**Symptoms:** No form appears in preview

**Check:**
1. Backend receives request? (`[DEBUG BACKEND STEP 1]`)
2. AI API called? (`[DEBUG BACKEND STEP 2]`)
3. Form parsed? (`[DEBUG BACKEND STEP 3]`)
4. Response sent? (`[DEBUG BACKEND STEP 4]`)
5. Frontend receives? (`[DEBUG STEP 3]`)
6. State updated? (`[DEBUG STEP 5]`)
7. Preview renders? (`[DEBUG STEP 7]`)

**Fix:**
- Identify which step fails
- Check logs for error messages
- Verify data structure at each step

### Issue 3: "Server not reachable" Error

**Symptoms:** Error appears even when backend is running

**Check:**
1. Health check result (`[DEBUG] Backend is reachable`)
2. Actual network error? (`[DEBUG STEP 6] isRealNetworkError`)
3. Backend running? (`curl http://localhost:3000/health`)

**Fix:**
- Start backend: `cd backend && npm run dev`
- Verify health endpoint works
- Check CORS configuration

## Testing Checklist

1. **Backend Running:**
   ```bash
   curl http://localhost:3000/health
   # Should return: {"status":"ok"}
   ```

2. **Submit Different Prompts:**
   - Prompt 1: "Create a contact form"
   - Prompt 2: "Create a product request form for ABC Shop"
   - Check if forms are different

3. **Check Logs:**
   - Frontend: Browser console
   - Backend: Terminal
   - Compare prompts in logs
   - Compare AI responses in logs
   - Compare final forms in logs

4. **Verify Form Structure:**
   - Form has unique title
   - Form has fields array
   - Fields match the prompt
   - Form appears in preview

## Next Steps

1. Run the app with these logs
2. Submit 2-3 different prompts
3. Copy all logs (frontend + backend)
4. Compare:
   - Are prompts different?
   - Are AI responses different?
   - Are forms different?
   - Where does the flow break?

The logs will reveal the exact root cause.


