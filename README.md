# Smart Complaint & Service Management Portal

A Spring Boot enterprise web application designed to log, manage, assign, track, and resolve service complaints. It features a responsive JSP + AJAX frontend, RESTful APIs, secure BCrypt password hashing, and auto-history log auditing.

---

## 🛠️ Technology Stack
- **Java**: Version 17
- **Framework**: Spring Boot (v3.x)
- **Persistence**: Spring Data JPA & Hibernate
- **Database**: MySQL Driver (3306)
- **UI Engine**: JSP (JavaServer Pages), JSTL, and AJAX (using Fetch API)
- **Security**: Spring Security Crypto (BCrypt password encoder)
- **Build Tool**: Maven

---

## 🚀 Setup Instructions

### 1. Database Configuration
Make sure the existing MySQL server and `complaint_portal` database are running on `localhost:3306`.

The application is configured to initialize the database from [schema.sql](src/main/resources/schema.sql). The script creates the tables and seeds the default admin, agent, and customer accounts.

### 2. Application Properties Configuration
Copy [application.properties.example](src/main/resources/application.properties.example) to `src/main/resources/application.properties`, then update the database credentials for your local MySQL installation:
```properties
spring.datasource.url=jdbc:mysql://localhost:3306/complaint_portal?useSSL=false&serverTimezone=UTC
spring.datasource.username=root
spring.datasource.password=YOUR_MYSQL_PASSWORD
```

### 3. Run the Application
From the project root, run the included PowerShell script:
```powershell
cd "D:\WiproJava\WiproProject_ComplaintPortal-main"
.\run-project.ps1
```

Alternatively, run Maven directly:
```bash
mvn spring-boot:run
```

The project requires Java 17. Once started, open [http://localhost:8080/](http://localhost:8080/) in your browser. To stop the application, press `Ctrl+C`.

### 4. Default Login Credentials
Use the login page at [http://localhost:8080/login](http://localhost:8080/login). The seeded accounts are:

| Role | Email | Password | User ID |
| --- | --- | --- | ---: |
| Admin | `admin@complaintportal.com` | `password123` | 1 |
| Support Agent | `agent@complaintportal.com` | `password123` | 2 |
| Customer | `customer@complaintportal.com` | `password123` | 3 |

> **Note:** `spring.sql.init.mode=always` is enabled. On startup, `schema.sql` is executed and can recreate the tables and reset the seeded data. Do not use this configuration with production data.

---

## 📁 Packages Structure
- `com.mciet.complaintportal.controller`: Handles view navigation routing and API controllers.
- `com.mciet.complaintportal.service`: Core business logic interface/implementations (e.g. BCrypt logic, audit trailing).
- `com.mciet.complaintportal.repository`: Spring Data JPA repository layers.
- `com.mciet.complaintportal.entity`: JPA persistence mappings to MySQL tables.
- `com.mciet.complaintportal.dto`: Strongly typed JSON request/response transfer objects.
- `com.mciet.complaintportal.exception`: Global Rest Advice handler and custom application exceptions.

---

## 📍 API Reference List

### 🔒 Authentication (`/api/auth`)
* `POST /api/auth/register` - Registers a new user (Customer, Agent, or Admin).
* `POST /api/auth/login` - Validates user credentials, returns user details on success.

### 📋 Complaints Management (`/api/complaints`)
* `POST /api/complaints` - Submits a new customer complaint.
* `GET /api/complaints/{id}` - Retrieves detailed information about a single complaint.
* `GET /api/complaints/customer/{customerId}` - Lists all complaints filed by a customer.
* `GET /api/complaints/agent/{agentId}` - Lists all complaints assigned to an agent.
* `PUT /api/complaints/{id}/status` - Updates a complaint's status with remarks.

### 👑 Admin Utilities (`/api/admin`)
* `GET /api/admin/users` - Lists all users registered in the system (no password output).
* `GET /api/admin/users/role/{role}` - Lists users filtered by role.
* `GET /api/admin/complaints` - Lists all registered complaints.
* `PUT /api/admin/complaints/{complaintId}/assign/{agentId}` - Assigns/re-assigns a support agent to a complaint.
* `GET /api/admin/dashboard/stats` - Fetches aggregate counts of system components.

### 🎧 Agent Actions (`/api/agent`)
* `GET /api/agent/{agentId}/complaints` - Lists complaints assigned to the agent.
* `PUT /api/agent/{agentId}/complaints/{complaintId}/resolve` - Marks a complaint as RESOLVED with remarks.
* `GET /api/agent/{agentId}/complaints/{complaintId}/history` - Fetches status history timeline for auditing.
