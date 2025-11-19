# How to Run - Password Manager Application

## Quick Start (Easiest Method)

### Option 1: Automated Quick Start
1. Double-click `QUICK_START.bat`
2. This will automatically:
   - Deploy backend (if not already done)
   - Deploy frontend (if not already done)
   - Start backend server
   - Start Metro bundler
3. In a new terminal, run: `npm run android` or `npm run ios`

### Option 2: Step-by-Step Manual Start

#### Step 1: Deploy Backend (First Time Only)
```cmd
deploy-backend.bat
```

#### Step 2: Start Backend Server
```cmd
start-backend.bat
```
**Keep this window open!** The backend must be running.

#### Step 3: Deploy Frontend (First Time Only)
```cmd
deploy-frontend.bat
```

#### Step 4: Start Metro Bundler
Open a **new terminal window** and run:
```cmd
npm start
```
**Keep this window open!** Metro bundler must be running.

#### Step 5: Run the App
Open **another new terminal window** and run:
```cmd
npm run android
```
or for iOS:
```cmd
npm run ios
```

## What Each Script Does

### `deploy-backend.bat`
- Checks Python installation
- Creates Python virtual environment
- Installs all backend dependencies
- Creates `.env` configuration file

### `start-backend.bat`
- Activates virtual environment
- Starts FastAPI server on port 8000
- Server accessible at: http://localhost:8000

### `deploy-frontend.bat`
- Checks Node.js installation
- Installs all frontend dependencies
- Verifies API configuration

### `QUICK_START.bat`
- Runs all deployment scripts if needed
- Starts backend in a new window
- Starts Metro bundler in a new window

## Verification

### Check Backend is Running
1. Open browser: http://localhost:8000/docs
2. You should see API documentation
3. Or check: http://localhost:8000/health

### Check Frontend Connection
1. Start the app on your device/emulator
2. Try to login or signup
3. If it works, connection is successful!

## Important Notes

1. **Backend must be running** before starting the app
2. **Metro bundler must be running** before starting the app
3. **Keep all terminal windows open** while using the app
4. **Database is already configured** at 192.168.2.234
5. **API URL is configured** to point to your system (192.168.43.116:8000)

## Troubleshooting

### Backend won't start
- Make sure Python 3.8+ is installed
- Run `deploy-backend.bat` again
- Check if port 8000 is already in use

### Frontend won't connect
- Make sure backend is running (check http://localhost:8000/health)
- Verify API URL in `src/services/api.ts` matches your IP
- Check Windows Firewall settings

### App crashes on startup
- Make sure Metro bundler is running
- Try clearing cache: `npm start -- --reset-cache`
- Reinstall dependencies: Delete `node_modules` and run `npm install`

## System Information

- **System**: desktop-73869k4\dell
- **IP Address**: 192.168.43.116
- **Backend Port**: 8000
- **Database**: 192.168.2.234:3306

## Need Help?

See `DEPLOYMENT_GUIDE.md` for detailed troubleshooting and advanced configuration.


