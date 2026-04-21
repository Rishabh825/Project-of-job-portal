-- Create new MySQL user for Job Portal
CREATE USER IF NOT EXISTS 'jobportal'@'localhost' IDENTIFIED BY 'JobPortal@123';

-- Grant all privileges on job_portal database
GRANT ALL PRIVILEGES ON job_portal.* TO 'jobportal'@'localhost';

-- Refresh privileges
FLUSH PRIVILEGES;

-- Verify user was created
SELECT 'MySQL User Successfully Created!' AS status;
SELECT User, Host FROM mysql.user WHERE User = 'jobportal';
