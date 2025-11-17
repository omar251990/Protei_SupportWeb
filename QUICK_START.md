# Protei_SupportWeb - Quick Start Guide

Get up and running in **5 minutes**! ⚡

---

## Prerequisites

- **Docker** and **Docker Compose** installed
- **Git** installed
- 8 GB RAM available
- 20 GB disk space

---

## Step 1: Clone Repository

```bash
git clone https://github.com/your-org/Protei_SupportWeb.git
cd Protei_SupportWeb
```

---

## Step 2: Start the Application

```bash
docker-compose up -d
```

This will start:
- PostgreSQL database with sample data
- Redis cache
- Backend API (NestJS)
- Frontend (React)
- MinIO file storage

**Wait 30-60 seconds** for all services to start.

---

## Step 3: Access the Application

Open your browser and go to:

**http://localhost:3000**

---

## Step 4: Login

Use the default admin credentials:

- **Email**: `admin@protei.com`
- **Password**: `Password123!`

---

## 🎉 You're In!

Explore the application:

1. **Dashboard**: Overview of tickets, tasks, operations
2. **Tickets**: Create and manage support tickets
3. **Tasks**: Kanban board for task management
4. **Operations**: Plan and execute change operations
5. **Documents**: Upload and manage documentation
6. **Reports**: View performance analytics

---

## Sample Users

The system comes with pre-loaded users for testing:

| Email | Password | Role |
|-------|----------|------|
| `admin@protei.com` | `Password123!` | Admin |
| `john.manager@protei.com` | `Password123!` | Manager |
| `mike.tl@protei.com` | `Password123!` | Team Leader |
| `david.eng@protei.com` | `Password123!` | L2 Engineer |
| `emily.l1@protei.com` | `Password123!` | L1 Engineer |

---

## Common Tasks

### Create a New Ticket

1. Navigate to **Tickets** → **New Ticket**
2. Fill in the form:
   - Title: "Test ticket"
   - Customer: Select "Acme Corporation"
   - Severity: High
   - Type: Incident
3. Click **Create Ticket**

### Assign a Task

1. Navigate to **Tasks** → **Kanban Board**
2. Create a new task
3. Drag it to "In Progress" column
4. The task status updates automatically

### Approve an Operation

1. Navigate to **Operations** → **Pending Approval**
2. Click on an operation
3. Review the details
4. Click **Approve** or **Reject**

---

## Accessing Other Services

### API Documentation (Swagger)
**http://localhost:5000/api/docs**

Interactive API documentation with "Try it out" functionality.

### MinIO Console (File Storage)
**http://localhost:9001**

- Username: `minio_admin`
- Password: `minio_password`

### Database (PostgreSQL)

Connect using any PostgreSQL client:

```
Host: localhost
Port: 5432
Database: protei_supportweb
Username: postgres
Password: postgres
```

---

## Stopping the Application

```bash
docker-compose down
```

To remove all data (reset):
```bash
docker-compose down -v
```

---

## Next Steps

### Configure for Your Organization

1. **Change Passwords**: Update default admin password
2. **Add Users**: Create users for your team
3. **Add Customers**: Add your customers
4. **Configure Email**: Set up SMTP in backend `.env`
5. **Customize Branding**: Update logo and colors

### Production Deployment

See [DEPLOYMENT.md](DEPLOYMENT.md) for production deployment guide.

---

## Troubleshooting

### Services won't start
```bash
# Check logs
docker-compose logs -f

# Restart a specific service
docker-compose restart backend
```

### Can't access localhost:3000
- Wait a bit longer (services may still be starting)
- Check if port 3000 is already in use
- Try `docker-compose ps` to see service status

### Database connection error
- Ensure PostgreSQL container is running: `docker-compose ps postgres`
- Check PostgreSQL logs: `docker-compose logs postgres`

### Need help?
- Read the [README.md](README.md)
- Check [API Documentation](API_DOCUMENTATION.md)
- Review [Architecture](ARCHITECTURE.md)

---

## System Overview

```
┌──────────────────────────────────────────┐
│  Browser (http://localhost:3000)         │
└────────────────┬─────────────────────────┘
                 │
┌────────────────▼─────────────────────────┐
│  React Frontend                          │
│  - Modern UI with Material Design        │
│  - Real-time updates (WebSocket)         │
└────────────────┬─────────────────────────┘
                 │ REST API
┌────────────────▼─────────────────────────┐
│  NestJS Backend (port 5000)              │
│  - RESTful API                           │
│  - JWT Authentication                    │
│  - Real-time notifications               │
└────┬──────────────────────────┬──────────┘
     │                          │
┌────▼──────────┐      ┌────────▼────────┐
│  PostgreSQL   │      │  Redis          │
│  (port 5432)  │      │  (port 6379)    │
│  - Main DB    │      │  - Cache        │
│  - Sample data│      │  - Sessions     │
└───────────────┘      └─────────────────┘
```

---

**Happy Building! 🚀**

For more information, see the [full README](README.md).
