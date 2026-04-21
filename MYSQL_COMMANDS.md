# MySQL Connection Commands

## Connect to MySQL as root (no password)
mysql -u root

## Connect to MySQL as jobportal user
mysql -u jobportal -p
# Password: JobPortal@123

## Connect directly without password prompt (jobportal user)
mysql -u jobportal -pJobPortal@123

## Connect to specific database (job_portal)
mysql -u jobportal -pJobPortal@123 job_portal

---

# Useful MySQL Commands (once connected)

## View all databases
SHOW DATABASES;

## Select job_portal database
USE job_portal;

## Show all tables in current database
SHOW TABLES;

## View users table structure
DESC users;

## View jobs table structure
DESC jobs;

## View applications table structure
DESC applications;

## View all users
SELECT * FROM users;

## View all jobs
SELECT * FROM jobs;

## View all applications
SELECT * FROM applications;

## View user count
SELECT COUNT(*) as total_users FROM users;

## View job count
SELECT COUNT(*) as total_jobs FROM jobs;

## View application count
SELECT COUNT(*) as total_applications FROM applications;

## View all users with email
SELECT id, name, email, city FROM users;

## View all active jobs
SELECT title, company, location, type, salary FROM jobs WHERE status = 'active';

## View all jobs with applicants
SELECT title, company, applicants FROM jobs;

## Exit MySQL
EXIT;
# or
QUIT;

---

# Quick One-Liner Commands (from terminal, no interactive prompt)

## Check database connection
mysql -u jobportal -pJobPortal@123 -e "SELECT 'Connected Successfully!' AS status;"

## List all databases
mysql -u jobportal -pJobPortal@123 -e "SHOW DATABASES;"

## Show all tables in job_portal
mysql -u jobportal -pJobPortal@123 -e "USE job_portal; SHOW TABLES;"

## Show user count
mysql -u jobportal -pJobPortal@123 -e "USE job_portal; SELECT COUNT(*) as users FROM users;"

## Show all jobs with details
mysql -u jobportal -pJobPortal@123 -e "USE job_portal; SELECT title, company, location, salary FROM jobs;"

## Show table structure
mysql -u jobportal -pJobPortal@123 -e "USE job_portal; DESC users;"

## Backup database
mysqldump -u jobportal -pJobPortal@123 job_portal > job_portal_backup.sql

## Restore database from backup
mysql -u jobportal -pJobPortal@123 job_portal < job_portal_backup.sql

---

# Your Database Credentials
Username: jobportal
Password: JobPortal@123
Database: job_portal
Host: localhost
Port: 3306
