# RayaForm AI - Installation Guide (বাংলা)

## সমস্যা: 
Node.js ইনস্টল নেই, তাই website চালু হচ্ছে না।

## সমাধান - ধাপে ধাপে:

### ধাপ ১: Node.js ডাউনলোড করুন
1. Browser এ যান: **https://nodejs.org/**
2. **LTS Version** (বাম পাশের সবুজ বোতাম) ডাউনলোড করুন
3. ফাইলটি `.msi` extension এ থাকবে (যেমন: `node-v20.x.x-x64.msi`)

### ধাপ ২: Node.js ইনস্টল করুন
1. ডাউনলোড করা `.msi` ফাইলটি double-click করুন
2. Installation wizard এ "Next" চাপুন
3. License agreement accept করুন
4. Installation path default রাখুন (Next চাপুন)
5. সব default options select করুন
6. "Install" চাপুন
7. Installation শেষ হলে "Finish" চাপুন

### ধাপ ৩: Computer Restart করুন
- **জরুরি**: Node.js install করার পর computer restart করুন অথবা সব terminal/PowerShell windows বন্ধ করে নতুন window খুলুন

### ধাপ ৪: Verify করুন
নতুন PowerShell বা Command Prompt খুলে এই commands run করুন:
```powershell
node --version
npm --version
```
দুইটিই version number দেখাবে (যেমন: v20.10.0)

### ধাপ ৫: Website চালু করুন
1. Project folder এ যান:
```powershell
cd "C:\Users\Rohan\Documents\Raya form"
```

2. Dependencies install করুন:
```powershell
npm install
```
(এটি প্রথমবার 2-3 minute লাগতে পারে)

3. Server start করুন:
```powershell
npm run dev
```

4. Browser এ যান: **http://localhost:5173/**

## সহজ উপায় (Batch File ব্যবহার):
Node.js install করার পর, project folder এ `START_SERVER.bat` file double-click করুন।

## এখনই দেখতে চাইলে:
`preview.html` file double-click করুন browser এ দেখার জন্য (static preview, full app নয়)

---

## সমস্যা হলে:
- Node.js install করার পর computer restart করুন
- নতুন terminal window ব্যবহার করুন
- Error message screenshot নিয়ে জানান

