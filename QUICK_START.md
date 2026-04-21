# Quick Start Guide - Full Job Portal Setup

## 📋 Prerequisites
- Node.js (v16+)
- MySQL Server running
- Terminal/Command prompt

## 🚀 Step 1: Start Backend Server

```bash
# Terminal 1
cd /Users/prachidumyan/Documents/jobPortalNew/job-portal-backend

# Start development server (with auto-restart)
npm run dev

# Expected output:
# Connected to MySQL database
# Database tables initialized
# Server running on http://localhost:5000
```

## 🎨 Step 2: Start Frontend Server

```bash
# Terminal 2
cd /Users/prachidumyan/Documents/jobPortalNew/design-post-panel

# Start development server
npm run dev

# Expected output:
# VITE v... ready in ... ms
# Local: http://localhost:5173/
```

## ✅ Step 3: Verify Everything is Working

### Backend Check:
```bash
# In any terminal
curl http://localhost:5000/health

# Expected response:
# {"status":"Server is running"}
```

### Database Check:
```bash
mysql -u jobportal -pJobPortal@123 job_portal -e "SELECT COUNT(*) FROM jobs;"

# Expected output:
# COUNT(*)
# 3
```

### Open in Browser:
Visit: `http://localhost:5173`

## 🧪 Test Complete Flow

### 1️⃣ Register New Account
1. Click "Register" button
2. Fill in form:
   - Name: Your name
   - Email: test@example.com
   - Password: test123456
   - Phone: 9876543210
   - City: Bangalore
   - Qualification: Select any option
3. Click "Create Account"
4. Should see "Account created! Welcome to JobVault"

### 2️⃣ Login with Account
1. You should be auto-logged in
2. See username in navbar
3. Click on username to verify you're logged in

### 3️⃣ Browse Jobs
1. Home page shows jobs from database
2. Use filters to search:
   - By role (category)
   - By location
   - By job type
   - By qualification
3. See "3 jobs found" (sample data)

### 4️⃣ Apply for Jobs
1. Click "Apply Now" on any job
2. See success toast: "Application Submitted!"
3. Backend should show application in database

### 5️⃣ Verify in Database
```bash
# Check new user
mysql -u jobportal -pJobPortal@123 job_portal -e "SELECT id, name, email FROM users WHERE email='test@example.com';"

# Check applications
mysql -u jobportal -pJobPortal@123 job_portal -e "SELECT COUNT(*) FROM applications;"

# Should show at least 1 application
```

### 6️⃣ Test Logout
1. Click "Logout" button
2. See "Logged out! See you next time!"
3. Login button should reappear
4. Token removed from localStorage

## 🔧 Troubleshooting

### Backend Won't Start
```bash
# Check if port 5000 is in use
lsof -i :5000

# If in use, kill process
kill -9 <PID>

# Or change port in .env
PORT=5001
```

### Frontend Won't Start
```bash
# Check if port 5173 is in use
lsof -i :5173

# Clear cache and reinstall
rm -rf node_modules
npm install
npm run dev
```

### Database Connection Error
```bash
# Check MySQL is running
mysql -u jobportal -pJobPortal@123 -e "SELECT 1;"

# If error, verify credentials in backend/.env
DB_HOST=localhost
DB_USER=jobportal
DB_PASSWORD=JobPortal@123
DB_NAME=job_portal
```

### Forgot MySQL Password
```bash
# Reset and recreate user
mysql -u root < job-portal-backend/create-user.sql
```

### API Returns 401/403 Errors
- Token may have expired (24 hours)
- Token not in localStorage
- Try logging in again
- Check Authorization header in Network tab

## 📊 Database Commands

### View All Data
```bash
mysql -u jobportal -pJobPortal@123 job_portal

# Then in MySQL:
SELECT * FROM users;
SELECT * FROM jobs;
SELECT * FROM applications;
SELECT COUNT(*) FROM users;
```

### Reset Database (Remove All Data)
```bash
mysql -u jobportal -pJobPortal@123 -e "DROP DATABASE job_portal;"
mysql -u jobportal -pJobPortal@123 < job-portal-backend/database.sql
```

## 📱 Multi-Terminal Setup (Recommended)

### Terminal Layout:
```
┌─────────────────────────────────┐
│ Terminal 1: Backend (npm run dev) │
│ $ cd job-portal-backend          │
│ $ npm run dev                     │
│ [Server running on 5000]          │
├─────────────────────────────────┤
│ Terminal 2: Frontend (npm run dev)│
│ $ cd design-post-panel           │
│ $ npm run dev                     │
│ [Server running on 5173]          │
├─────────────────────────────────┤
│ Terminal 3: MySQL & Utils         │
│ $ mysql -u jobportal -p...        │
│ [Available for queries]           │
└─────────────────────────────────┘
```

## 🔒 Default Test Credentials

From sample data:
```
Email: john@example.com
Password: [Hash - created during sample data setup]
```

### Create Your Own Test Account:
1. Register at http://localhost:5173/register
2. Use any email/password combination
3. Will be stored securely in MySQL

## 📈 What Happens When You...

### Register
1. POST to `/api/auth/register`
2. Password hashed with bcryptjs
3. User saved to MySQL `users` table
4. Auto-login with returned token

### Login
1. POST to `/api/auth/login`
2. Email/password verified against database
3. JWT token generated (24 hour expiry)
4. Token stored in localStorage
5. User data stored in localStorage

### View Jobs
1. GET request to `/api/jobs`
2. All active jobs fetched from MySQL
3. Jobs filtered client-side by criteria
4. Rendered with React components

### Apply for Job
1. POST to `/api/applications/apply`
2. JWT token validates in Authorization header
3. Application saved to `applications` table
4. Applicant count incremented

### Logout
1. POST to `/api/auth/logout`
2. Token removed from localStorage
3. User data cleared
4. Redirected to home

## 💡 Tips

- Keep both terminals open while developing
- DevTools Network tab shows all API calls
- Check Console for error details
- Database auto-creates on backend startup
- Sample data created automatically
- Token visible in localStorage: `localStorage.getItem('token')`

## 🎓 Learning Resources

- Backend: [job-portal-backend/README.md](job-portal-backend/README.md)
- APIs: [FRONTEND_API_INTEGRATION.md](FRONTEND_API_INTEGRATION.md)
- Database: [job-portal-backend/DATABASE_SETUP.md](job-portal-backend/DATABASE_SETUP.md)
- MySQL: [job-portal-backend/MYSQL_COMMANDS.md](job-portal-backend/MYSQL_COMMANDS.md)

## ✨ You're All Set!

Your Job Portal is ready to use. Start both servers and visit http://localhost:5173

Happy job hunting! 🚀
