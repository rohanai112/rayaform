# Debug Trace Guide - RayaForm AI

## Comprehensive Logging Added

Debug logging has been added at every critical step to trace the exact root cause of form generation failures.

## Logging Points

### STEP 1: Frontend Input Capture
**File:** `src/components/MessageInput.tsx`
- Logs when submit handler is called
- Logs message content before sending
- Logs if submit is blocked (empty message or loading)

**Look for:**
```
[DEBUG] MessageInput.handleSubmit called
[DEBUG] message: <user input>
[DEBUG] Sending message: <trimmed message>
```

### STEP 2: Frontend Request Preparation
**File:** `src/components/CreateFormAI.tsx` (handleSendMessage)
- Logs when handleSendMessage is called
- Logs API endpoint URL
- Logs request payload
- Logs before fetch call

**Look for:**
```
[DEBUG STEP 1] handleSendMessage called with: <prompt>
[DEBUG STEP 2] API_ENDPOINTS.GENERATE_FORM: <URL>
[DEBUG STEP 2] Request payload: { prompt: "..." }
[DEBUG STEP 2] About to send fetch request...
```

### STEP 3: Network Request
**File:** `src/components/CreateFormAI.tsx`
- Logs response status
- Logs response headers
- Logs if response is OK

**Look for:**
```
[DEBUG STEP 2] Fetch completed
[DEBUG STEP 2] Response status: 200 OK
[DEBUG STEP 2] Response ok: true
```

### STEP 4: Backend Request Reception
**File:** `backend/server.js` (POST /api/generate-form)
- Logs when request is received
- Logs request method, headers, body
- Logs extracted prompt
- Logs API key status

**Look for:**
```
[DEBUG BACKEND STEP 1] Request received at /api/generate-form
[DEBUG BACKEND STEP 1] Request body: { prompt: "..." }
[DEBUG BACKEND STEP 1] Extracted prompt: <prompt>
[DEBUG BACKEND STEP 1] API Key present: true
```

### STEP 5: AI Response Processing
**File:** `backend/server.js`
- Logs DeepSeek API response
- Logs raw AI content
- Logs JSON parsing
- Logs form structure

**Look for:**
```
[DEBUG BACKEND STEP 2] DeepSeek response received
[DEBUG BACKEND STEP 2] Raw AI content: <content>
[DEBUG BACKEND STEP 2] JSON parsed successfully
[DEBUG BACKEND STEP 3] Form found in parsed response
[DEBUG BACKEND STEP 3] Form title: <title>
[DEBUG BACKEND STEP 3] Form fields count: <number>
```

### STEP 6: Backend Response
**File:** `backend/server.js`
- Logs final response payload structure
- Logs exact JSON being sent

**Look for:**
```
[DEBUG BACKEND STEP 4] Sending response to frontend
[DEBUG BACKEND STEP 4] Response payload: { success: true, data: { form: {...} } }
```

### STEP 7: Frontend Response Parsing
**File:** `src/components/CreateFormAI.tsx`
- Logs raw backend response
- Logs response structure
- Logs form data extraction
- Logs form validation

**Look for:**
```
[DEBUG STEP 3] Raw backend response: <full JSON>
[DEBUG STEP 3] data.data?.form: <form object>
[DEBUG STEP 4] Validating form structure...
[DEBUG STEP 4] formData.fields length: <number>
[DEBUG STEP 5] completeForm created: <form object>
[DEBUG STEP 5] Setting currentForm state...
```

### STEP 8: State Updates
**File:** `src/components/CreateFormAI.tsx` (useEffect)
- Logs when currentForm changes
- Logs form fields
- Logs loading state

**Look for:**
```
[DEBUG STATE] currentForm changed: <form object>
[DEBUG STATE] currentForm?.fields.length: <number>
[DEBUG STATE] isLoading: false
```

### STEP 9: Preview Rendering
**File:** `src/components/CreateFormAI.tsx` (render)
- Logs when preview renders
- Logs currentForm in render

**Look for:**
```
[DEBUG STEP 7] Rendering preview
[DEBUG STEP 7] currentForm exists: true
[DEBUG STEP 7] currentForm.fields.length: <number>
```

### STEP 10: Error Handling
**File:** `src/components/CreateFormAI.tsx` (catch block)
- Logs error details
- Logs error type detection
- Logs if it's a real network error

**Look for:**
```
[DEBUG STEP 6] ERROR CAUGHT
[DEBUG STEP 6] Error name: <error type>
[DEBUG STEP 6] Error message: <error message>
[DEBUG STEP 6] isRealNetworkError: <true/false>
```

## How to Use This Debug Trace

1. **Open Browser Console** (F12 → Console tab)
2. **Open Backend Terminal** (where server.js is running)
3. **Submit a form prompt**
4. **Follow the logs in order:**
   - Frontend logs appear in browser console
   - Backend logs appear in terminal
5. **Identify where the flow breaks:**
   - If logs stop at STEP 1 → Input not captured
   - If logs stop at STEP 2 → Request not sent
   - If logs stop at STEP 3 → Network failure
   - If logs stop at STEP 4 → Backend not receiving
   - If logs stop at STEP 5 → AI API failure
   - If logs stop at STEP 6 → Response not sent
   - If logs stop at STEP 7 → Response parsing failure
   - If logs stop at STEP 8 → State not updating
   - If logs stop at STEP 9 → Render issue

## Common Issues to Check

### Issue 1: Request Never Sent
**Symptoms:** No STEP 2 logs
**Check:**
- Is submit handler firing? (STEP 1 logs)
- Is message empty?
- Is isLoading blocking?

### Issue 2: Network Error
**Symptoms:** STEP 2 logs show fetch error
**Check:**
- Is backend running? (`curl http://localhost:3000/health`)
- Is CORS configured?
- Is port 3000 correct?

### Issue 3: Backend Not Receiving
**Symptoms:** No STEP 4 logs in backend
**Check:**
- Is backend server running?
- Is route `/api/generate-form` correct?
- Check backend terminal for any errors

### Issue 4: AI API Failure
**Symptoms:** STEP 5 logs show error
**Check:**
- Is DEEPSEEK_API_KEY set in backend .env?
- Is API key valid?
- Check DeepSeek API response

### Issue 5: Invalid Response Structure
**Symptoms:** STEP 7 logs show "form data not found"
**Check:**
- Backend response structure (STEP 6 logs)
- Frontend parsing logic (STEP 7 logs)
- Response JSON structure mismatch

### Issue 6: Form Not Rendering
**Symptoms:** STEP 8 shows form exists but STEP 9 doesn't render
**Check:**
- Conditional rendering logic
- currentForm state value
- Preview component props

## Next Steps

1. Run the app with these logs
2. Submit a test prompt
3. Copy all logs (frontend + backend)
4. Identify the exact step where it fails
5. Report the root cause based on logs



