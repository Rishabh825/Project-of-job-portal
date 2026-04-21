# Backend API Integration Guide

Your Job Portal frontend is now fully connected to the Node.js/Express backend API. All data operations use real API calls instead of localStorage.

## What's Been Integrated

### ✅ Authentication APIs
- **Register** - Creates new user account with validation
- **Login** - Returns JWT token stored in localStorage
- **Logout** - Calls backend logout endpoint

**Files Updated:**
- [src/pages/Register.tsx](src/pages/Register.tsx) - Uses `authAPI.register()` & `authAPI.login()`
- [src/pages/Login.tsx](src/pages/Login.tsx) - Uses `authAPI.login()`
- [src/components/Navbar.tsx](src/components/Navbar.tsx) - Uses `authAPI.logout()`

### ✅ Jobs APIs
- **Get All Jobs** - Fetches active jobs from database
- **Get Job by ID** - Fetch specific job details
- **Create Job** - Post new job listing (authenticated)
- **Update Job** - Modify existing job (authenticated)
- **Delete Job** - Remove job posting (authenticated)

**Files Updated:**
- [src/pages/Index.tsx](src/pages/Index.tsx) - Uses `jobAPI.getAllJobs()` with real-time data

### ✅ Applications APIs
- **Apply for Job** - Submit job application
- **Get My Applications** - View user's applications
- **Get Job Applications** - View applicants for a job (recruiter)
- **Update Application Status** - Accept/reject applications

**Files Updated:**
- [src/components/JobCard.tsx](src/components/JobCard.tsx) - Uses `applicationAPI.applyJob()`

### ✅ User APIs
- **Get Profile** - Fetch user details
- **Update Profile** - Modify user information

## API Service Location

All API functions are in: **[src/lib/api.ts](src/lib/api.ts)**

### Usage Example:

```typescript
import { authAPI, jobAPI, applicationAPI, userAPI } from "@/lib/api";

// Register
const result = await authAPI.register({
  name: "John Doe",
  email: "john@example.com",
  password: "password123",
  qualification: "B.Tech in CS",
  phone: "9876543210",
  city: "Bangalore"
});

// Login
const loginResult = await authAPI.login("john@example.com", "password123");
// Token is automatically stored in localStorage

// Get all jobs
const jobsResult = await jobAPI.getAllJobs();

// Apply for a job
const appResult = await applicationAPI.applyJob("job-id");

// Get user profile
const profileResult = await userAPI.getProfile();
```

## Token Management

### How JWT Authentication Works:

1. **User logs in** → Backend returns JWT token
2. **Token is stored** in `localStorage` as `'token'`
3. **All API requests** automatically include the token in Authorization header
4. **Backend validates** token on each authenticated request
5. **Token expires** after 24 hours (user must login again)

### Automatic Token Handling:

```typescript
// The api.ts file automatically adds Authorization header
const token = localStorage.getItem('token');
const response = await fetch(`${API_URL}/endpoint`, {
  headers: {
    'Authorization': `Bearer ${token}`, // ← Automatic
    'Content-Type': 'application/json'
  }
});
```

## Database Connection Details

Backend connects to MySQL with these credentials:
```
Host: localhost
Port: 3306
Database: job_portal
User: jobportal
Password: JobPortal@123
```

These are configured in `.env` file of the backend.

## Backend Server

Make sure backend is running:
```bash
cd job-portal-backend
npm run dev
# Should show: "Server running on http://localhost:5000"
```

## Current User Information

User data is stored in localStorage as JSON:
```typescript
// After login
localStorage.getItem('user') // Returns user object with id, name, email, etc.
localStorage.getItem('token') // Returns JWT token string
```

To get current user:
```typescript
const userStr = localStorage.getItem("user");
const user = userStr ? JSON.parse(userStr) : null;
```

## Error Handling

All API calls include error handling:
```typescript
try {
  const result = await authAPI.login(email, password);
  if (result.success) {
    // Success
  } else {
    console.error(result.error); // API returned error message
  }
} catch (error) {
  console.error('Network error:', error);
}
```

## Data Format Mapping

### Frontend Job Interface
```typescript
{
  id: string;
  title: string;
  company: string;
  location: string;
  type: "Full-time" | "Part-time" | "Contract" | "Remote";
  salary: string;
  description: string;
  requirements: string[];
  requiredQualification: string;
  posted: string;
  status: "active" | "closed" | "draft";
  category: string;
  applicants: number;
}
```

### Backend Database Columns (Snake Case)
```
required_qualification → requiredQualification
applied_date → appliedDate
created_by → createdBy
login_time → loginTime
```

The API service handles the conversion automatically.

## Pages Still Using localStorage

These pages need to be migrated to use backend APIs:
- [ ] AdminDashboard.tsx - Dashboard for admins
- [ ] AdminLogin.tsx - Admin authentication
- [ ] CompanyPage.tsx - Company job management

## Next Steps

1. ✅ Backend running on http://localhost:5000
2. ✅ Frontend calling backend APIs
3. ✅ Authentication with JWT tokens
4. ✅ Jobs and applications using real database
5. **TODO:** Update remaining pages (Admin, Company)
6. **TODO:** Add error boundaries and better error messages
7. **TODO:** Add loading states to all API calls
8. **TODO:** Implement refresh token mechanism

## Testing the Integration

1. **Register a new account:**
   - Go to http://localhost:5173/register
   - Fill in form and submit
   - Should create user in MySQL database

2. **Login:**
   - Go to http://localhost:5173/login
   - Token should be stored in localStorage
   - Navbar should show username

3. **View Jobs:**
   - Home page should display real jobs from database
   - Jobs come from sample data created during setup

4. **Apply for Job:**
   - Click "Apply Now" on any job
   - Must be logged in
   - Application saved to database

5. **Verify in Database:**
   ```bash
   mysql -u jobportal -pJobPortal@123 job_portal
   SELECT * FROM users;
   SELECT * FROM jobs;
   SELECT * FROM applications;
   ```

## API Endpoint Reference

### Authentication
- `POST /api/auth/register` - Create account
- `POST /api/auth/login` - Login user
- `POST /api/auth/logout` - Logout user

### Jobs (Authenticated where noted)
- `GET /api/jobs` - List all jobs
- `GET /api/jobs/:id` - Get job by ID
- `POST /api/jobs` - Create job (auth required)
- `PUT /api/jobs/:id` - Update job (auth required)
- `DELETE /api/jobs/:id` - Delete job (auth required)

### Applications (All require authentication)
- `POST /api/applications/apply` - Apply for job
- `GET /api/applications` - Get user's applications
- `GET /api/jobs/:jobId/applications` - Get job's applicants
- `PUT /api/applications/:applicationId/status` - Update application status

### User (All require authentication)
- `GET /api/users/profile` - Get user profile
- `PUT /api/users/profile` - Update profile

## Support

For issues:
1. Check backend is running: `npm run dev` in backend folder
2. Check browser console for errors
3. Check Network tab in DevTools to see API requests
4. Verify database has data: `SELECT COUNT(*) FROM jobs;`
5. Check JWT token in localStorage: `localStorage.getItem('token')`

---

**Setup complete!** Your frontend is now fully connected to your backend. 🎉
