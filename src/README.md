#  Customer Support Ticketing System (Rust)

A scalable and feature-rich backend system built using "Rust + Axum", designed to manage customer support tickets across multiple channels. Includes role-based access, filtering, knowledge base, analytics, and real-time-ready architecture.

---

## Features

-  "User Management" with JWT-based roles (Admin, Agent)
-  "Ticket Management" (status, priority, assignment)
-  "Search & Filtering" by status, priority, date, agent, customer
-  "Knowledge Base CRUD" (FAQs and self-help)
-  "Analytics" (basic reports on ticket data)
-  "Pagination" for scalable performance
-  "Swagger API Docs" using Utoipa



##  Tech Stack

- "Rust" + "Axum" – web framework
- "PostgreSQL" – database
- "SeaORM" – ORM
- "JWT" – for role-based auth
- "Utoipa" – OpenAPI/Swagger docs
- "Tokio" – async runtime


 ## Setup Instructions

### 1.  Prerequisites

- Install [Rust](https://www.rust-lang.org/tools/install)
- Set up PostgreSQL locally or with Docker

### 2. Project Structure

project_root/ ├── src/ 
                 │   
                 ├── main.rs        # Entry point │   
                 ├── api.rs         # All handler functions │   
                 ├── routes.rs      # All route definitions │   
                 ├── auth.rs        # Role-based JWT logic │   
                 ├── error_handle.rs       # Error handling │   
                 ├── app_state.rs          # DB setup (SeaORM) │   
                 ├── docs.rs    # Swagger docs (utoipa) │    
                 │   
                 └── entity/        # SeaORM models 
             ├── Cargo.toml         # Dependencies 
             ├── .env               # Secrets & database config

### 3. Configure .env

Create a `.env` file in the project root:

```env
DB_url=postgresql://postgres:YOUR_PASSWORD@localhost:5432/customer_support_db
JWT_SECRET=your-secret-key
RUST_LOG=debug
```

**Using Supabase (Recommended):**
```env
DB_url=postgresql://postgres:YOUR_PASSWORD@db.xxxxx.supabase.co:5432/postgres
JWT_SECRET=your-secret-key
RUST_LOG=debug
```

### 4. Setup Database

**Option A: Using Supabase**
1. Go to your Supabase dashboard → SQL Editor
2. Run the SQL from `schema.sql` to create tables

**Option B: Using Local PostgreSQL**
```bash
# Create database
psql -U postgres -c "CREATE DATABASE customer_support_db;"

# Apply schema
psql -U postgres -d customer_support_db -f schema.sql
```

### 5. Run the Application

```bash
# Start the server
cargo run --bin customer_support_system
```

The server will start on **http://127.0.0.1:3000**

Access Swagger UI at:
📍 **http://127.0.0.1:3000/**

---

## 🧪 Testing the API

### Using PowerShell Script:
```powershell
.\test_api.ps1
```

### Using Postman:
1. **Create User** - POST `http://127.0.0.1:3000/users`
   ```json
   {
     "email": "admin@example.com",
     "name": "Admin User",
     "password_hash": "password123",
     "role": "admin"
   }
   ```

2. **Login** - POST `http://127.0.0.1:3000/login`
   ```json
   {
     "email": "admin@example.com",
     "password": "password123"
   }
   ```
   Copy the returned `token`

3. **List Users** - GET `http://127.0.0.1:3000/users`
   - Add Header: `Authorization: Bearer YOUR_TOKEN`

### Using cURL:
```bash
# Create user
curl -X POST http://127.0.0.1:3000/users \
  -H "Content-Type: application/json" \
  -d '{"email":"test@example.com","name":"Test","password_hash":"pass","role":"admin"}'

# Login
curl -X POST http://127.0.0.1:3000/login \
  -H "Content-Type: application/json" \
  -d '{"email":"test@example.com","password":"pass"}'
```

---

## 📋 Available Endpoints

| Method | Endpoint | Auth Required | Description |
|--------|----------|---------------|-------------|
| POST | `/login` | No | Login and get JWT token |
| POST | `/users` | No | Create new user |
| GET | `/users` | Yes (Admin) | List all users |
| POST | `/customers` | No | Create customer |
| GET | `/customers` | Yes | List customers |
| POST | `/tickets` | No | Create ticket |
| GET | `/tickets` | Yes (Admin) | List all tickets |
| GET | `/tickets/{id}` | Yes | Get ticket by ID |
| PATCH | `/tickets/{id}/assign` | Yes (Admin) | Assign ticket to agent |
| PUT | `/tickets/{id}/status` | Yes | Update ticket status |
| GET | `/tickets/search` | Yes | Search tickets |
| POST | `/kb` | Yes (Agent/Admin) | Create knowledge base article |
| GET | `/kb` | Yes | List articles |
| GET | `/kb/search` | No | Search articles |

---

## 📦 Includes:
- ✅ JWT-based authentication with role-based access control
- ✅ Ticket filtering & pagination
- ✅ Knowledge base management
- ✅ Customer-facing ticket system
- ✅ PostgreSQL/Supabase integration
- ✅ Swagger/OpenAPI documentation
- ✅ Automated test scripts