# Employee Management System - Setup Instructions

## Prerequisites
- Java 17 or later
- Maven 3.8 or later
- MySQL running on XAMPP (port 3306)
- MySQL credentials: username = `MySQL`, password = empty

## Step 1: Setup Database

1. Open phpMyAdmin or MySQL command line
2. Run the SQL script from `sql/database_setup.sql`:
   ```sql
   CREATE DATABASE IF NOT EXISTS company_db;
   USE company_db;
   
   CREATE TABLE IF NOT EXISTS employee (
       emp_id INT PRIMARY KEY AUTO_INCREMENT,
       emp_name VARCHAR(100) NOT NULL,
       department VARCHAR(50) NOT NULL,
       salary DECIMAL(10, 2) NOT NULL,
       email VARCHAR(100),
       phone VARCHAR(15),
       created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
   );
   
   CREATE TABLE IF NOT EXISTS student (
       student_id INT PRIMARY KEY AUTO_INCREMENT,
       student_name VARCHAR(100) NOT NULL,
       email VARCHAR(100) NOT NULL,
       phone VARCHAR(15),
       course VARCHAR(50),
       batch_year INT,
       created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
   );
   
   -- Insert sample data
   INSERT INTO employee (emp_name, department, salary, email, phone) VALUES
   ('John Doe', 'IT', 75000.00, 'john@company.com', '9876543210'),
   ('Jane Smith', 'HR', 55000.00, 'jane@company.com', '9876543211'),
   ('Robert Johnson', 'Finance', 65000.00, 'robert@company.com', '9876543212'),
   ('Mary Williams', 'IT', 80000.00, 'mary@company.com', '9876543213'),
   ('James Brown', 'Sales', 60000.00, 'james@company.com', '9876543214');
   
   INSERT INTO student (student_name, email, phone, course, batch_year) VALUES
   ('Alice Cooper', 'alice@college.edu', '9001122333', 'B.Tech CSE', 2024),
   ('Bob Dylan', 'bob@college.edu', '9001122334', 'B.Tech IT', 2024),
   ('Charlie Davis', 'charlie@college.edu', '9001122335', 'MCA', 2023);
   ```

## Step 2: Build the Project with Maven

Navigate to the project directory and run:
```bash
mvn clean install
```

## Step 3: Run with Tomcat Maven Plugin

Run the application with embedded Tomcat:
```bash
mvn tomcat7:run
```

The application will be available at: **http://localhost:8080/emp-system**

## Step 4: Access the Application

- **Home Page**: http://localhost:8080/emp-system/
- **Search Employee**: http://localhost:8080/emp-system/jsp/employeeSearch.jsp
- **Register Student**: http://localhost:8080/emp-system/jsp/studentRegistration.jsp

## Features

### 1. Employee Search
- Search for employees using their Employee ID
- View employee details: Name, Department, Salary, Email, Phone

### 2. Student Registration
- Register new students with name, email, phone, course, and batch year
- Data is stored in the database
- Confirmation message on successful registration

## Database Connection Details

- **Driver**: MySQL JDBC Driver (com.mysql.cj.jdbc.Driver)
- **URL**: jdbc:mysql://localhost:3306/company_db
- **Username**: MySQL
- **Password**: (empty)

File: `src/main/java/com/app/util/DBConnection.java`

## Project Structure

```
employee-management-system/
├── pom.xml                                 # Maven configuration
├── sql/
│   └── database_setup.sql                 # Database initialization script
├── src/
│   └── main/
│       ├── java/com/app/
│       │   ├── servlet/
│       │   │   ├── EmployeeSearchServlet.java
│       │   │   └── StudentRegistrationServlet.java
│       │   └── util/
│       │       └── DBConnection.java       # JDBC utility class
│       └── webapp/
│           ├── index.jsp                   # Home page
│           ├── WEB-INF/
│           │   └── web.xml                 # Web application configuration
│           └── jsp/
│               ├── employeeSearch.jsp      # Employee search form
│               ├── employeeResult.jsp      # Employee search results
│               ├── studentRegistration.jsp # Student registration form
│               └── studentRegistrationResult.jsp # Registration confirmation
```

## Troubleshooting

### MySQL Connection Error
- Ensure MySQL is running in XAMPP
- Verify credentials in `DBConnection.java`
- Check if the database exists: `company_db`

### Maven Build Issues
- Clear Maven cache: `mvn clean`
- Update dependencies: `mvn dependency:resolve`
- Ensure Java 17+ is installed

### Application Not Accessible
- Check if Tomcat is running on port 8080
- Verify the application context path: `/emp-system`
- Look for startup errors in the console

## Next Steps

1. **Enhance Features**:
   - Add employee update and delete functionality
   - Add student search and edit options
   - Implement authentication/login

2. **Improve Database**:
   - Add more fields (address, department codes, etc.)
   - Create additional tables for relationships
   - Implement audit trails

3. **UI Improvements**:
   - Add data validation on client-side (JavaScript)
   - Implement pagination for large datasets
   - Add search filters and sorting

4. **Security**:
   - Implement SQL injection prevention (already using PreparedStatements)
   - Add input validation and sanitization
   - Implement secure password handling for admin

