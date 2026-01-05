# DeepSeek API Integration Guide for RayaForm AI

## Overview
This guide outlines everything needed to integrate DeepSeek API into your backend for AI-powered form generation.

---

## 1. Backend Requirements

### 1.1 DeepSeek API Account Setup

**Step 1: Get DeepSeek API Key**
1. Visit [DeepSeek Platform](https://platform.deepseek.com/)
2. Sign up or log in to your account
3. Navigate to API Keys section
4. Create a new API key
5. **Store this key securely in your backend environment variables** (never expose to frontend)

**Step 2: API Endpoint**
- Base URL: `https://api.deepseek.com/v1/chat/completions`
- Model: `deepseek-chat` (recommended) or `deepseek-coder` (for code generation)

### 1.2 Backend Technology Stack Options

**Option A: Node.js/Express**
```bash
npm install axios dotenv
```

**Option B: Python/FastAPI**
```bash
pip install openai requests python-dotenv
```

**Option C: Python/Flask**
```bash
pip install flask requests python-dotenv
```

---

## 2. Backend Implementation

### 2.1 Environment Variables

Create a `.env` file in your backend:

```env
DEEPSEEK_API_KEY=sk-your-actual-api-key-here
DEEPSEEK_API_URL=https://api.deepseek.com/v1/chat/completions
DEEPSEEK_MODEL=deepseek-chat
```

### 2.2 Node.js/Express Example

**File: `routes/formGeneration.js`**

```javascript
const express = require('express');
const axios = require('axios');
const router = express.Router();

router.post('/generate-form', async (req, res) => {
  try {
    const { prompt } = req.body;

    if (!prompt || !prompt.trim()) {
      return res.status(400).json({ error: 'Prompt is required' });
    }

    // Construct the system prompt for form generation
    const systemPrompt = `You are an expert form builder. Analyze the user's requirements and generate a JSON structure for a form with the following schema:

{
  "title": "Form Title",
  "description": "Form description",
  "buttonText": "Submit",
  "buttonColor": "from-purple-600 to-pink-600",
  "fields": [
    {
      "id": "unique-id",
      "type": "text|email|phone|date|textarea|select|radio|checkbox|file",
      "label": "Field Label",
      "placeholder": "Placeholder text",
      "required": true|false,
      "options": ["Option 1", "Option 2"] // Only for select/radio
    }
  ]
}

Generate a valid JSON response only, no additional text.`;

    // Call DeepSeek API
    const response = await axios.post(
      process.env.DEEPSEEK_API_URL,
      {
        model: process.env.DEEPSEEK_MODEL || 'deepseek-chat',
        messages: [
          {
            role: 'system',
            content: systemPrompt
          },
          {
            role: 'user',
            content: prompt
          }
        ],
        temperature: 0.7,
        max_tokens: 2000
      },
      {
        headers: {
          'Authorization': `Bearer ${process.env.DEEPSEEK_API_KEY}`,
          'Content-Type': 'application/json'
        }
      }
    );

    // Extract and parse the JSON response
    const aiResponse = response.data.choices[0].message.content;
    
    // Clean the response (remove markdown code blocks if present)
    let formData = aiResponse.trim();
    if (formData.startsWith('```json')) {
      formData = formData.replace(/```json\n?/g, '').replace(/```\n?/g, '');
    } else if (formData.startsWith('```')) {
      formData = formData.replace(/```\n?/g, '');
    }

    const parsedForm = JSON.parse(formData);

    // Validate and save to database
    // TODO: Add database save logic here

    res.json({
      success: true,
      form: parsedForm
    });

  } catch (error) {
    console.error('Form generation error:', error);
    res.status(500).json({
      error: 'Failed to generate form',
      message: error.message
    });
  }
});

module.exports = router;
```

### 2.3 Python/FastAPI Example

**File: `routes/form_generation.py`**

```python
from fastapi import APIRouter, HTTPException
from pydantic import BaseModel
import openai
import os
import json
import re

router = APIRouter()

class FormPrompt(BaseModel):
    prompt: str

@router.post("/generate-form")
async def generate_form(form_prompt: FormPrompt):
    try:
        if not form_prompt.prompt or not form_prompt.prompt.strip():
            raise HTTPException(status_code=400, detail="Prompt is required")

        # Initialize DeepSeek client (using OpenAI-compatible API)
        client = openai.OpenAI(
            api_key=os.getenv("DEEPSEEK_API_KEY"),
            base_url="https://api.deepseek.com/v1"
        )

        system_prompt = """You are an expert form builder. Analyze the user's requirements and generate a JSON structure for a form with the following schema:

{
  "title": "Form Title",
  "description": "Form description",
  "buttonText": "Submit",
  "buttonColor": "from-purple-600 to-pink-600",
  "fields": [
    {
      "id": "unique-id",
      "type": "text|email|phone|date|textarea|select|radio|checkbox|file",
      "label": "Field Label",
      "placeholder": "Placeholder text",
      "required": true|false,
      "options": ["Option 1", "Option 2"]
    }
  ]
}

Generate a valid JSON response only, no additional text."""

        response = client.chat.completions.create(
            model=os.getenv("DEEPSEEK_MODEL", "deepseek-chat"),
            messages=[
                {"role": "system", "content": system_prompt},
                {"role": "user", "content": form_prompt.prompt}
            ],
            temperature=0.7,
            max_tokens=2000
        )

        ai_response = response.choices[0].message.content
        
        # Clean the response
        form_data = ai_response.strip()
        if form_data.startswith('```json'):
            form_data = re.sub(r'```json\n?', '', form_data).replace('```', '')
        elif form_data.startswith('```'):
            form_data = re.sub(r'```\n?', '', form_data)

        parsed_form = json.loads(form_data)

        # TODO: Save to database

        return {
            "success": True,
            "form": parsed_form
        }

    except json.JSONDecodeError as e:
        raise HTTPException(status_code=500, detail=f"Failed to parse AI response: {str(e)}")
    except Exception as e:
        raise HTTPException(status_code=500, detail=f"Failed to generate form: {str(e)}")
```

---

## 3. Frontend Integration

### 3.1 Update DashboardHome.tsx

Update the `handleGenerateForm` function to call your backend:

```typescript
const handleGenerateForm = async () => {
  if (!prompt.trim()) {
    toast.error('Please enter a prompt to generate a form')
    return
  }

  setIsGenerating(true)
  try {
    const response = await fetch('http://localhost:3000/api/generate-form', {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
      },
      body: JSON.stringify({ prompt }),
    })

    const data = await response.json()

    if (data.success) {
      toast.success('Form generated successfully!')
      // Navigate to form builder with generated form data
      navigate('/dashboard/create', { 
        state: { formData: data.form } 
      })
    } else {
      toast.error(data.error || 'Failed to generate form')
    }
  } catch (error) {
    console.error('Error generating form:', error)
    toast.error('Failed to generate form. Please try again.')
  } finally {
    setIsGenerating(false)
  }
}
```

### 3.2 Update FormBuilder.tsx

Accept initial form data from navigation state:

```typescript
import { useLocation } from 'react-router-dom'

const FormBuilder = () => {
  const location = useLocation()
  const initialFormData = location.state?.formData

  const [formTitle, setFormTitle] = useState(initialFormData?.title || 'Untitled Form')
  const [formDescription, setFormDescription] = useState(initialFormData?.description || '')
  const [buttonText, setButtonText] = useState(initialFormData?.buttonText || 'Submit')
  const [buttonColor, setButtonColor] = useState(initialFormData?.buttonColor || 'from-purple-600 to-pink-600')
  const [fields, setFields] = useState<FormField[]>(
    initialFormData?.fields || [
      { id: '1', type: 'text', label: 'Full Name', placeholder: 'Enter your full name', required: true },
      { id: '2', type: 'email', label: 'Email Address', placeholder: 'Enter your email', required: true },
    ]
  )
  // ... rest of component
}
```

---

## 4. Database Schema

### 4.1 Forms Table

```sql
CREATE TABLE forms (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(id),
  title VARCHAR(255) NOT NULL,
  description TEXT,
  button_text VARCHAR(50) DEFAULT 'Submit',
  button_color VARCHAR(50) DEFAULT 'from-purple-600 to-pink-600',
  status VARCHAR(20) DEFAULT 'draft', -- draft, active, inactive
  slug VARCHAR(255) UNIQUE,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);
```

### 4.2 Form Fields Table

```sql
CREATE TABLE form_fields (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  form_id UUID REFERENCES forms(id) ON DELETE CASCADE,
  field_type VARCHAR(50) NOT NULL, -- text, email, phone, etc.
  label VARCHAR(255) NOT NULL,
  placeholder TEXT,
  required BOOLEAN DEFAULT false,
  field_order INTEGER NOT NULL,
  options JSONB, -- For select/radio fields
  created_at TIMESTAMP DEFAULT NOW()
);
```

### 4.3 Submissions Table

```sql
CREATE TABLE submissions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  form_id UUID REFERENCES forms(id) ON DELETE CASCADE,
  submission_data JSONB NOT NULL, -- Store all field responses
  submitted_at TIMESTAMP DEFAULT NOW(),
  ip_address VARCHAR(45),
  user_agent TEXT
);
```

---

## 5. Additional Backend Endpoints Needed

### 5.1 Save Form
```
POST /api/forms
Body: { form data }
Response: { success: true, formId: "..." }
```

### 5.2 Get Form
```
GET /api/forms/:id
Response: { form data with fields }
```

### 5.3 Update Form
```
PUT /api/forms/:id
Body: { updated form data }
Response: { success: true }
```

### 5.4 Get Submissions
```
GET /api/forms/:id/submissions
Response: { submissions: [...] }
```

### 5.5 Submit Form Response
```
POST /api/forms/:slug/submit
Body: { field responses }
Response: { success: true }
```

---

## 6. Security Considerations

1. **API Key Security**
   - Never expose DeepSeek API key to frontend
   - Store in environment variables
   - Use secrets management (AWS Secrets Manager, HashiCorp Vault, etc.)

2. **Rate Limiting**
   - Implement rate limiting on form generation endpoint
   - Prevent abuse and control costs

3. **Input Validation**
   - Validate and sanitize user prompts
   - Limit prompt length
   - Check for malicious content

4. **Error Handling**
   - Don't expose API errors to frontend
   - Log errors server-side
   - Return user-friendly error messages

5. **Authentication**
   - Require user authentication for form generation
   - Track usage per user
   - Implement quotas/limits

---

## 7. Cost Optimization

1. **Caching**
   - Cache similar form prompts
   - Store generated forms in database

2. **Token Management**
   - Set appropriate `max_tokens` limits
   - Use streaming for large responses (optional)

3. **Model Selection**
   - `deepseek-chat` is cost-effective
   - Consider model pricing before switching

---

## 8. Testing

### 8.1 Test Prompts

```
"I need a form to collect product demo requests from customers with their name, email, phone, company name, and preferred demo date"

"Create a contact form with name, email, message, and a checkbox for newsletter subscription"

"Build a job application form with personal info, work experience, education, and resume upload"
```

### 8.2 Test Cases

1. Valid prompt → Should generate form structure
2. Empty prompt → Should return error
3. Very long prompt → Should handle gracefully
4. Invalid JSON response → Should handle parsing errors
5. API failure → Should return user-friendly error

---

## 9. Deployment Checklist

- [ ] DeepSeek API key stored in production environment variables
- [ ] Backend API endpoints deployed and accessible
- [ ] CORS configured for frontend domain
- [ ] Rate limiting implemented
- [ ] Error logging configured
- [ ] Database migrations run
- [ ] Frontend API URLs updated to production
- [ ] SSL/HTTPS enabled
- [ ] Monitoring and alerts set up

---

## 10. Next Steps

1. **Set up backend server** (Node.js/Python)
2. **Configure environment variables** with DeepSeek API key
3. **Implement form generation endpoint**
4. **Set up database** (PostgreSQL/MySQL/MongoDB)
5. **Update frontend** to call backend API
6. **Test end-to-end flow**
7. **Deploy to production**

---

## Support Resources

- [DeepSeek API Documentation](https://platform.deepseek.com/api_docs)
- [DeepSeek Pricing](https://platform.deepseek.com/pricing)
- [OpenAI-Compatible API Guide](https://platform.deepseek.com/docs)

