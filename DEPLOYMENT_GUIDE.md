# Deployment Guide - Password Manager Application

This guide will help you deploy the Password Manager application on your Windows system (desktop-73869k4\dell).

## System Requirements

### Backend Requirements
- Python 3.8 or higher
- pip (Python package manager)
- MySQL database access (already configured at 192.168.2.234)

### Frontend Requirements
- Node.js 20 or higher
- npm (comes with Node.js)
- React Native development environment (for mobile app)

## Network Configuration

- **Your System IP**: 192.168.43.116
- **Database Server**: 192.168.2.234:3306
- **Backend API Port**: 8000
- **Frontend API URL**: http://192.168.43.116:8000

## Step-by-Step Deployment

### Step 1: Deploy Backend

1. **Open Command Prompt or PowerShell** as Administrator (recommended)

2. **Navigate to project directory**:
   ```cmd
   cd C:\Users\DELL\Desktop\Uss_Project
   ```

3. **Run the backend deployment script**:
   ```cmd
   deploy-backend.bat
   ```

   This script will:
   - Check Python installation
   - Create virtual environment
   - Install all Python dependencies
   - Create .env configuration file

4. **Start the backend server**:
   ```cmd
   start-backend.bat
   ```

   Or manually:
   ```cmd
   cd backend
   venv\Scripts\activate
   uvicorn app.main:app --host 0.0.0.0 --port 8000
   ```

5. **Verify backend is running**:
   - Open browser and go to: http://localhost:8000/docs
   - You should see the API documentation
   - Check health endpoint: http://localhost:8000/health

### Step 2: Deploy Frontend

1. **Open a new Command Prompt or PowerShell window**

2. **Navigate to project directory**:
   ```cmd
   cd C:\Users\DELL\Desktop\Uss_Project
   ```

3. **Run the frontend deployment script**:
   ```cmd
   deploy-frontend.bat
   ```

   This script will:
   - Check Node.js installation
   - Install all npm dependencies
   - Verify API configuration

4. **Start Metro Bundler** (for React Native):
   ```cmd
   npm start
   ```

5. **Run on Android** (in a new terminal):
   ```cmd
   npm run android
   ```

   Or for iOS:
   ```cmd
   npm run ios
   ```

## Running the Application

### Option 1: Quick Start (Recommended)

1. **Terminal 1 - Start Backend**:
   ```cmd
   start-backend.bat
   ```

2. **Terminal 2 - Start Frontend**:
   ```cmd
   npm start
   ```

3. **Terminal 3 - Run on Device/Emulator**:
   ```cmd
   npm run android
   ```
   or
   ```cmd
   npm run ios
   ```

### Option 2: Manual Start

#### Backend:
```cmd
cd backend
venv\Scripts\activate
uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload
```

#### Frontend:
```cmd
npm start
```

Then in another terminal:
```cmd
npm run android
```

## Configuration Files

### Backend Configuration (backend/.env)
- Database connection: Already configured
- Server port: 8000
- Host: 0.0.0.0 (accessible from network)

### Frontend Configuration (src/services/api.ts)
- API Base URL: http://192.168.43.116:8000
- Update this if your IP address changes

## Verifying Deployment

### Backend Health Check
```cmd
curl http://localhost:8000/health
```

Or open in browser: http://localhost:8000/health

Expected response:
```json
{
  "status": "healthy",
  "database": "connected",
  "version": "1.0.0"
}
```

### Frontend Connection Test
1. Start the backend server
2. Start Metro bundler: `npm start`
3. Run the app: `npm run android`
4. Try to login or signup - this will test the API connection

## Troubleshooting

### Backend Issues

**Problem**: Python not found
- **Solution**: Install Python 3.8+ from https://www.python.org/
- Make sure to check "Add Python to PATH" during installation

**Problem**: Database connection failed
- **Solution**: 
  - Verify database server is accessible: `ping 192.168.2.234`
  - Check database credentials in `backend/.env`
  - Ensure MySQL is running on the database server

**Problem**: Port 8000 already in use
- **Solution**: 
  - Change port in `backend/.env`: `PORT=8001`
  - Update frontend API URL accordingly

### Frontend Issues

**Problem**: Node.js not found
- **Solution**: Install Node.js 20+ from https://nodejs.org/

**Problem**: Cannot connect to backend
- **Solution**:
  - Verify backend is running: http://localhost:8000/health
  - Check API URL in `src/services/api.ts`
  - Ensure firewall allows connections on port 8000
  - Try using `localhost` instead of IP if running on same machine

**Problem**: Metro bundler errors
- **Solution**:
  - Clear cache: `npm start -- --reset-cache`
  - Delete `node_modules` and reinstall: `rmdir /s node_modules` then `npm install`

### Network Issues

**Problem**: Cannot access from other devices
- **Solution**:
  - Ensure Windows Firewall allows port 8000
  - Verify backend is running on `0.0.0.0` not `127.0.0.1`
  - Check that devices are on the same network

## Firewall Configuration

To allow access from other devices on your network:

1. Open Windows Defender Firewall
2. Click "Advanced settings"
3. Click "Inbound Rules" → "New Rule"
4. Select "Port" → Next
5. Select "TCP" and enter port "8000"
6. Allow the connection
7. Apply to all profiles
8. Name it "Password Manager Backend"

## Security Notes

1. **JWT Secret Key**: Update `JWT_SECRET_KEY` in `backend/.env` with a strong random key
   - Generate with: `openssl rand -hex 32`

2. **Encryption Key**: Update `ENCRYPTION_KEY` in `backend/.env` with a strong random key
   - Generate with: `openssl rand -hex 32`

3. **Database Credentials**: Keep `backend/.env` secure and never commit it to version control

## API Endpoints

Once deployed, the API will be available at:
- **Base URL**: http://192.168.43.116:8000
- **Documentation**: http://192.168.43.116:8000/docs
- **Health Check**: http://192.168.43.116:8000/health

## Support

If you encounter any issues:
1. Check the backend logs in the terminal
2. Check the frontend logs in Metro bundler
3. Verify all services are running
4. Check network connectivity
5. Review the troubleshooting section above

## Quick Reference Commands

```cmd
# Deploy backend
deploy-backend.bat

# Start backend
start-backend.bat

# Deploy frontend
deploy-frontend.bat

# Start frontend Metro
npm start

# Run Android app
npm run android

# Run iOS app
npm run ios
```

---

**Deployment Date**: $(Get-Date)
**System**: desktop-73869k4\dell
**IP Address**: 192.168.43.116


