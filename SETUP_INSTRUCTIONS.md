# Setup Instructions for AI Form Generation

## ✅ All Files Updated

The backend and frontend have been updated to work together for AI form generation.

## 📋 Steps to Run

### 1. Install Backend Dependencies

```bash
cd backend
npm install
```

### 2. Verify Environment Variables

Make sure `backend/.env` contains:
```
DEEPSEEK_API_KEY=sk-c3d8fb737b149aeb5004b07986167d
DEEPSEEK_API_URL=https://api.deepseek.com/v1/chat/completions
PORT=3000
```

### 3. Start Backend Server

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

### 4. Start Frontend (in a new terminal)

```bash
npm run dev
```

Frontend will run on `http://localhost:5173`

### 5. Test the AI Form Generator

1. Navigate to: `http://localhost:5173/dashboard/create`
2. Type a prompt like: "Create a contact form with name, email, and message"
3. Click Send or press Enter
4. The AI will generate the form and display it in the preview

## 🔧 Files Updated

1. **backend/server.js** - Simplified server with direct DeepSeek API integration
2. **backend/package.json** - Updated scripts (removed ES modules)
3. **src/components/CreateFormAI.tsx** - Updated to use port 3000 and simplified response handling
4. **backend/.env** - Updated with new API key

## 🐛 Troubleshooting

### Backend won't start
- Check if port 3000 is already in use
- Verify `.env` file exists in `backend/` directory
- Make sure dependencies are installed: `npm install`

### Frontend can't connect
- Ensure backend is running on port 3000
- Check browser console for CORS errors
- Verify the API endpoint: `http://localhost:3000/api/generate-form`

### API Key issues
- Verify the API key in `backend/.env` is correct
- Check backend console for "API Key: Loaded" message

## ✨ Features

- ✅ Simple, working backend server
- ✅ Direct DeepSeek API integration
- ✅ Frontend chat interface
- ✅ Form preview in sidebar
- ✅ Error handling and user feedback
