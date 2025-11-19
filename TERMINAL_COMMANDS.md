# Terminal Commands - Password Manager

## ⚠️ Important: PowerShell vs CMD

**If you're using PowerShell** (default in Windows 10/11), you need to add `.\` before batch file names:
```powershell
.\deploy-backend.bat
```

**If you're using CMD**, you can run without `.\`:
```cmd
deploy-backend.bat
```

---

## First-Time Setup (Run Once)

### Terminal 1 - Deploy Backend:

**PowerShell:**
```powershell
cd C:\Users\DELL\Desktop\Uss_Project
.\deploy-backend.bat
```

**CMD:**
```cmd
cd C:\Users\DELL\Desktop\Uss_Project
deploy-backend.bat
```

### Terminal 2 - Deploy Frontend:

**PowerShell:**
```powershell
cd C:\Users\DELL\Desktop\Uss_Project
.\deploy-frontend.bat
```

**CMD:**
```cmd
cd C:\Users\DELL\Desktop\Uss_Project
deploy-frontend.bat
```

---

## Running the Application (Every Time)

### Terminal 1 - Start Backend:

**PowerShell:**
```powershell
cd C:\Users\DELL\Desktop\Uss_Project
.\start-backend.bat
```

**CMD:**
```cmd
cd C:\Users\DELL\Desktop\Uss_Project
start-backend.bat
```

**Keep this terminal open!** The backend must be running.

### Terminal 2 - Start Metro Bundler:

**PowerShell or CMD:**
```powershell
cd C:\Users\DELL\Desktop\Uss_Project
npm start
```

**Keep this terminal open!** Metro bundler must be running.

### Terminal 3 - Run Android App:

**PowerShell or CMD:**
```powershell
cd C:\Users\DELL\Desktop\Uss_Project
npm run android
```

Or for iOS:
```powershell
npm run ios
```

---

## Manual Commands (Without Batch Files)

### Terminal 1 - Start Backend Manually:

**PowerShell:**
```powershell
cd C:\Users\DELL\Desktop\Uss_Project\backend
.\venv\Scripts\Activate.ps1
uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload
```

**Note:** If you get an execution policy error in PowerShell, run:
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

**CMD:**
```cmd
cd C:\Users\DELL\Desktop\Uss_Project\backend
venv\Scripts\activate
uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload
```

### Terminal 2 - Start Metro Bundler:
```powershell
cd C:\Users\DELL\Desktop\Uss_Project
npm start
```

### Terminal 3 - Run App:
```powershell
cd C:\Users\DELL\Desktop\Uss_Project
npm run android
```

---

## Quick Copy-Paste Commands (PowerShell)

### First Time Setup:
```powershell
cd C:\Users\DELL\Desktop\Uss_Project
.\deploy-backend.bat
.\deploy-frontend.bat
```

### Every Time You Run:
```powershell
# Terminal 1
cd C:\Users\DELL\Desktop\Uss_Project
.\start-backend.bat

# Terminal 2 (new window)
cd C:\Users\DELL\Desktop\Uss_Project
npm start

# Terminal 3 (new window)
cd C:\Users\DELL\Desktop\Uss_Project
npm run android
```

---

## Quick Copy-Paste Commands (CMD)

### First Time Setup:
```cmd
cd C:\Users\DELL\Desktop\Uss_Project
deploy-backend.bat
deploy-frontend.bat
```

### Every Time You Run:
```cmd
# Terminal 1
cd C:\Users\DELL\Desktop\Uss_Project
start-backend.bat

# Terminal 2 (new window)
cd C:\Users\DELL\Desktop\Uss_Project
npm start

# Terminal 3 (new window)
cd C:\Users\DELL\Desktop\Uss_Project
npm run android
```

---

## Verification Commands

**Check if backend is running:**
```powershell
Invoke-WebRequest -Uri http://localhost:8000/health
```

Or open in browser: `http://localhost:8000/docs`

**Check your IP address:**
```powershell
ipconfig | Select-String "IPv4"
```

**Clear Metro cache:**
```powershell
npm start -- --reset-cache
```

---

## Troubleshooting Commands

**Reinstall backend dependencies:**
```powershell
cd C:\Users\DELL\Desktop\Uss_Project\backend
.\venv\Scripts\Activate.ps1
pip install -r requirements.txt
```

**Reinstall frontend dependencies:**
```powershell
cd C:\Users\DELL\Desktop\Uss_Project
Remove-Item -Recurse -Force node_modules
npm install
```

**Check if port 8000 is in use:**
```powershell
netstat -ano | Select-String ":8000"
```

**Fix PowerShell execution policy (if needed):**
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

---

## Summary

**PowerShell users:** Always use `.\` prefix for batch files:
- `.\deploy-backend.bat`
- `.\start-backend.bat`
- `.\deploy-frontend.bat`

**CMD users:** No prefix needed:
- `deploy-backend.bat`
- `start-backend.bat`
- `deploy-frontend.bat`

**Both:** npm commands work the same way:
- `npm start`
- `npm run android`
- `npm run ios`


