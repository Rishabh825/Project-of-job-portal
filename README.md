# Job Portal Backend API

Node.js/Express server for the Job Portal application with MySQL database.

## Setup Instructions

### Prerequisites
- Node.js (v16+)
- MySQL Server
- npm or yarn

### Installation

1. **Install Dependencies**
   ```bash
   npm install
   ```

2. **Configure Environment Variables**
   
   Create a `.env` file in the root directory:
   ```env
   DB_HOST=localhost
   DB_USER=root
   DB_PASSWORD=your_mysql_password
   DB_NAME=job_portal
   DB_PORT=3306
   PORT=5000
   JWT_SECRET=your_jwt_secret_key_change_this
   NODE_ENV=development
   ```

3. **Create MySQL Database**
   
   ```sql
   CREATE DATABASE job_portal;
   ```

4. **Start the Server**
   
   Development mode (with auto-restart):
   ```bash
   npm run dev
   ```
   
   Production mode:
   ```bash
   npm start
   ```

   The server will run on `http://localhost:5000`

## API Endpoints

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login user
- `POST /api/auth/logout` - Logout user (requires auth)

### Jobs
- `GET /api/jobs` - Get all active jobs
- `GET /api/jobs/:id` - Get specific job by ID
- `POST /api/jobs` - Create new job (requires auth)
- `PUT /api/jobs/:id` - Update job (requires auth)
- `DELETE /api/jobs/:id` - Delete job (requires auth)

### Applications
- `POST /api/applications/apply` - Apply for a job (requires auth)
- `GET /api/applications` - Get user's applications (requires auth)
- `GET /api/jobs/:jobId/applications` - Get applications for a job (requires auth)
- `PUT /api/applications/:applicationId/status` - Update application status (requires auth)

### Users
- `GET /api/users/profile` - Get user profile (requires auth)
- `PUT /api/users/profile` - Update user profile (requires auth)

## Project Structure

```
src/
├── config/
│   └── database.js          # Database configuration and initialization
├── controllers/
│   ├── authController.js    # Authentication logic
│   ├── jobController.js     # Job management logic
│   ├── applicationController.js  # Application handling
│   └── userController.js    # User profile management
├── routes/
│   ├── authRoutes.js        # Auth endpoints
│   ├── jobRoutes.js         # Job endpoints
│   ├── applicationRoutes.js # Application endpoints
│   └── userRoutes.js        # User endpoints
├── middleware/
│   └── auth.js              # JWT authentication middleware
└── server.js                # Express server setup
```

## Database Schema

### Users Table
- `id` (UUID, PK)
- `name` (varchar)
- `email` (varchar, unique)
- `password` (varchar)
- `qualification` (varchar)
- `phone` (varchar)
- `city` (varchar)
- `registered_at` (timestamp)
- `login_time` (timestamp)
- `logout_time` (timestamp)
- `last_active` (timestamp)

### Jobs Table
- `id` (UUID, PK)
- `title` (varchar)
- `company` (varchar)
- `company_description` (text)
- `location` (varchar)
- `type` (enum: Full-time, Part-time, Contract, Remote)
- `salary` (varchar)
- `description` (text)
- `requirements` (JSON)
- `required_qualification` (varchar)
- `posted` (timestamp)
- `status` (enum: active, closed, draft)
- `category` (varchar)
- `applicants` (int)
- `created_by` (UUID, FK to users)

### Applications Table
- `id` (UUID, PK)
- `user_id` (UUID, FK to users)
- `job_id` (UUID, FK to jobs)
- `applied_date` (timestamp)
- `status` (enum: pending, accepted, rejected)

## Frontend Integration

The frontend is configured to call the backend API at `http://localhost:5000/api`. 

See `src/lib/api.ts` in the frontend for API service functions.

## Security Notes

- JWT tokens are required for authenticated endpoints
- Tokens expire after 24 hours
- Passwords are hashed using bcryptjs
- CORS is enabled for development (localhost:5173)

## Troubleshooting

1. **Database Connection Error**
   - Ensure MySQL is running
   - Check DB credentials in `.env`
   - Verify database exists

2. **CORS Error**
   - Make sure frontend is running on `http://localhost:5173`
   - Check CORS configuration in `server.js`

3. **JWT Token Issues**
   - Ensure `JWT_SECRET` is set in `.env`
   - Check token is being sent in Authorization header
   - Verify token hasn't expired

## Running Both Services

Terminal 1 (Backend):
```bash
cd job-portal-backend
npm run dev
```

Terminal 2 (Frontend):
```bash
cd design-post-panel
npm run dev
```

Both services will now be running and communicating with each other!
