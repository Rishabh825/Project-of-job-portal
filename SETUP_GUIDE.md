# Job Portal Setup Guide

## Quick Start

### Step 1: Setup MySQL Database

1. Install MySQL if not already installed
2. Open MySQL command line or MySQL Workbench
3. Create database:
   ```sql
   CREATE DATABASE job_portal;
   ```

### Step 2: Setup Backend

1. Navigate to backend folder:
   ```bash
   cd job-portal-backend
   ```

2. Configure `.env` file with your MySQL credentials:
   ```
   DB_HOST=localhost
   DB_USER=root
   DB_PASSWORD=<your_password>
   DB_NAME=job_portal
   DB_PORT=3306
   PORT=5000
   JWT_SECRET=your_super_secret_key_here
   NODE_ENV=development
   ```

3. Start backend server:
   ```bash
   npm run dev
   ```
   Server will run on `http://localhost:5000`

### Step 3: Setup Frontend

1. Navigate to frontend folder:
   ```bash
   cd design-post-panel
   ```

2. Ensure dependencies are installed:
   ```bash
   npm install
   ```

3. Start frontend:
   ```bash
   npm run dev
   ```
   Frontend will run on `http://localhost:5173`

### Step 4: Test the Application

1. Open `http://localhost:5173` in your browser
2. Navigate to Register page and create a new account
3. Login with your credentials
4. Browse jobs and apply
5. If admin/company, create and manage jobs

## Backend API Documentation

### Available Endpoints

**Auth**
- POST `/api/auth/register` - Register new user
- POST `/api/auth/login` - Login user
- POST `/api/auth/logout` - Logout user

**Jobs**
- GET `/api/jobs` - List all jobs
- GET `/api/jobs/:id` - Get job details
- POST `/api/jobs` - Create job (authenticated)
- PUT `/api/jobs/:id` - Update job (authenticated)
- DELETE `/api/jobs/:id` - Delete job (authenticated)

**Applications**
- POST `/api/applications/apply` - Apply for job (authenticated)
- GET `/api/applications` - Get my applications (authenticated)
- GET `/api/jobs/:jobId/applications` - Get job applications (authenticated)
- PUT `/api/applications/:applicationId/status` - Update application status (authenticated)

**Users**
- GET `/api/users/profile` - Get profile (authenticated)
- PUT `/api/users/profile` - Update profile (authenticated)

## Authentication Flow

1. User registers with email, password, and details
2. User logs in with email and password
3. Server returns JWT token
4. Frontend stores token in localStorage
5. All authenticated requests include token in Authorization header
6. Token expires after 24 hours

## Common Issues & Solutions

### "Cannot connect to database"
- Check MySQL service is running
- Verify credentials in `.env`
- Ensure database is created

### "CORS error"
- Backend CORS is configured for `http://localhost:5173`
- Ensure frontend is running on this URL
- Check backend server is running

### "Invalid token"
- Token may have expired (24 hour expiry)
- Try logging out and logging in again
- Check token is being sent in Authorization header

### Port already in use
- Backend default port: 5000
- Frontend default port: 5173
- Change ports in `.env` (backend) and `vite.config.ts` (frontend) if needed

## File Structure

```
jobPortalNew/
├── job-portal-backend/         # Express.js backend
│   ├── src/
│   │   ├── config/            # Database config
│   │   ├── controllers/       # Business logic
│   │   ├── routes/            # API endpoints
│   │   ├── middleware/        # Auth middleware
│   │   └── server.js          # Main server
│   ├── .env                   # Environment variables
│   └── package.json
│
└── design-post-panel/         # React frontend
    ├── src/
    │   ├── lib/
    │   │   ├── api.ts         # API service (NEW)
    │   │   └── store.ts       # Frontend store
    │   ├── components/
    │   ├── pages/
    │   └── App.tsx
    └── package.json
```

## Next Steps

☑ Backend server created and running
☑ Database tables auto-created
☑ Frontend connected to backend API
☑ Authentication implemented with JWT
☑ Ready to test!

For detailed API documentation, see `job-portal-backend/README.md`
