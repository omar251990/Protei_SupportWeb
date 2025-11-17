# Protei_SupportWeb

> **Enterprise Support Management Platform**
> A comprehensive web-based system for managing technical support teams, operations, and customer relationships.

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Node.js](https://img.shields.io/badge/Node.js-20.x-green.svg)](https://nodejs.org/)
[![React](https://img.shields.io/badge/React-18.x-blue.svg)](https://reactjs.org/)
[![TypeScript](https://img.shields.io/badge/TypeScript-5.x-blue.svg)](https://www.typescriptlang.org/)
[![PostgreSQL](https://img.shields.io/badge/PostgreSQL-14+-blue.svg)](https://www.postgresql.org/)

---

## 📋 Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Architecture](#architecture)
- [Technology Stack](#technology-stack)
- [Project Structure](#project-structure)
- [Getting Started](#getting-started)
  - [Prerequisites](#prerequisites)
  - [Installation](#installation)
  - [Configuration](#configuration)
  - [Running with Docker](#running-with-docker)
  - [Running Locally](#running-locally)
- [Documentation](#documentation)
- [API Documentation](#api-documentation)
- [Database](#database)
- [Deployment](#deployment)
- [Testing](#testing)
- [Contributing](#contributing)
- [License](#license)

---

## 🎯 Overview

**Protei_SupportWeb** is a modern, enterprise-grade web platform designed to manage all aspects of a technical support team's operations. It provides comprehensive tools for:

- **Ticket Management**: Track and resolve customer issues with SLA monitoring
- **Task Management**: Organize team tasks with Kanban boards
- **Operations/Change Management**: Execute planned operations with approval workflows
- **Project Management**: Manage customer projects with timelines and milestones
- **Team Evaluation**: Monitor and evaluate team performance with KPIs
- **Document Repository**: Store and version control technical documentation
- **Activity Tracking**: Complete audit trail of all user actions
- **Reports & Analytics**: Comprehensive dashboards and reports

---

## ✨ Features

### Core Modules

#### 🎫 Ticket Management
- **Chat-style ticket interface** (like Slack/Teams)
- Real-time updates via WebSocket
- SLA tracking with countdown timers
- AI-powered ticket suggestions
- Smart assignment based on workload
- Customer satisfaction tracking
- Multi-level priority and severity
- Rich attachments and comments
- Time tracking

#### ✅ Task Management
- **Kanban board** with drag & drop
- Subtasks and checklists
- Time estimation vs actual tracking
- Task dependencies
- Recurring tasks
- Team and personal views
- Due date notifications

#### 🔧 Operation/Change Management (MOP)
- **Step-by-step execution tracker**
- Two-level approval workflow (TL → Manager)
- Risk assessment
- Pre-checks and rollback plans
- Real-time execution monitoring
- Post-operation reports
- Scheduled operations with reminders

#### 📊 Project Management
- Customer-linked projects
- Timeline/Gantt view
- Milestones tracking
- Team assignment
- Document linking
- Budget tracking

#### 📈 Team Evaluation
- **Auto-calculated KPIs** from system data
- Monthly/quarterly evaluations
- Performance scoring (technical skills, communication, teamwork, etc.)
- Top performers leaderboard
- Trend analysis
- Self-evaluation + manager review

#### 📚 Document Center
- Version control
- Full-text search
- Categories: HLD, LLD, SOP, RCA, Manuals
- Access control per document
- Preview support (PDF, images)
- Download tracking
- Expiry date management

#### 👥 User & Customer Management
- Role-based access control (RBAC)
- User hierarchy: Admin → Manager → TL → Engineer
- Customer profiles with SLA settings
- Multiple contacts per customer

#### 📊 Dashboards & Reports
- Executive dashboard with KPIs
- Ticket trend charts
- SLA compliance reports
- Team performance reports
- Workload distribution
- Export to Excel/CSV/PDF

#### 🔔 Notifications
- In-app notifications
- Email notifications
- Real-time alerts via WebSocket
- Configurable notification preferences
- @mentions support

#### 📝 Activity Tracking & Audit
- Complete activity timeline
- Immutable audit logs
- User activity tracking
- Entity change history

---

## 🏗️ Architecture

Protei_SupportWeb follows a **three-tier architecture**:

```
┌─────────────────────────────────────────────────┐
│           Presentation Layer (React)            │
│  Modern UI with Material Design, Real-time WS  │
└────────────────┬────────────────────────────────┘
                 │ REST API / WebSocket
┌────────────────▼────────────────────────────────┐
│        Application Layer (NestJS)               │
│  Business Logic, Auth, RBAC, Notifications     │
└────────────────┬────────────────────────────────┘
                 │ TypeORM
┌────────────────▼────────────────────────────────┐
│         Data Layer (PostgreSQL + Redis)        │
│  Relational Data, Cache, Session Storage       │
└─────────────────────────────────────────────────┘
```

**Key Architectural Patterns**:
- **Modular Monolith**: Clear domain boundaries with NestJS modules
- **RESTful API**: Standard HTTP methods and status codes
- **Real-time Communication**: WebSocket via Socket.IO
- **CQRS-lite**: Separation of read/write operations where beneficial
- **Event-Driven**: Internal events for cross-module communication

---

## 🛠️ Technology Stack

### Backend
| Technology | Purpose |
|------------|---------|
| **NestJS** | Node.js framework with TypeScript |
| **TypeORM** | ORM for PostgreSQL |
| **PostgreSQL** | Primary relational database |
| **Redis** | Caching and session storage |
| **JWT** | Authentication tokens |
| **Passport** | Authentication strategies |
| **Socket.IO** | Real-time WebSocket communication |
| **Bull** | Background job queue |
| **Winston** | Logging |
| **Swagger** | API documentation |

### Frontend
| Technology | Purpose |
|------------|---------|
| **React 18** | UI framework |
| **TypeScript** | Type safety |
| **Material-UI (MUI)** | Component library |
| **Redux Toolkit** | State management |
| **RTK Query** | API data fetching |
| **React Router** | Client-side routing |
| **React Hook Form** | Form handling |
| **Recharts** | Charts and visualizations |
| **@dnd-kit** | Drag & drop (Kanban) |
| **TipTap** | Rich text editor |
| **Socket.IO Client** | Real-time updates |
| **Vite** | Build tool |

### Infrastructure
| Technology | Purpose |
|------------|---------|
| **Docker** | Containerization |
| **Docker Compose** | Multi-container orchestration |
| **Nginx** | Reverse proxy |
| **MinIO** | S3-compatible file storage |
| **PM2** | Process manager (production) |

---

## 📁 Project Structure

```
Protei_SupportWeb/
├── backend/                    # NestJS backend
│   ├── src/
│   │   ├── modules/            # Feature modules
│   │   │   ├── auth/           # Authentication & JWT
│   │   │   ├── users/          # User management
│   │   │   ├── customers/      # Customer management
│   │   │   ├── projects/       # Project management
│   │   │   ├── tickets/        # Ticket management
│   │   │   ├── tasks/          # Task management
│   │   │   ├── operations/     # Operation/Change management
│   │   │   ├── documents/      # Document repository
│   │   │   ├── evaluations/    # Team evaluations
│   │   │   ├── activities/     # Activity tracking
│   │   │   ├── notifications/  # Notification system
│   │   │   └── reports/        # Reports & analytics
│   │   ├── config/             # Configuration files
│   │   ├── common/             # Shared utilities
│   │   ├── guards/             # Auth guards
│   │   ├── decorators/         # Custom decorators
│   │   ├── main.ts             # Application entry point
│   │   └── app.module.ts       # Root module
│   ├── package.json
│   ├── tsconfig.json
│   ├── .env.example
│   └── Dockerfile
│
├── frontend/                   # React frontend
│   ├── src/
│   │   ├── components/         # Reusable components
│   │   │   ├── common/         # Common UI components
│   │   │   ├── layout/         # Layout components
│   │   │   └── forms/          # Form components
│   │   ├── pages/              # Page components
│   │   │   ├── Dashboard/
│   │   │   ├── Tickets/
│   │   │   ├── Tasks/
│   │   │   ├── Operations/
│   │   │   ├── Projects/
│   │   │   ├── Documents/
│   │   │   ├── Evaluations/
│   │   │   └── Settings/
│   │   ├── features/           # Feature slices (Redux)
│   │   ├── api/                # API client (RTK Query)
│   │   ├── hooks/              # Custom hooks
│   │   ├── utils/              # Utility functions
│   │   ├── types/              # TypeScript types
│   │   ├── App.tsx             # Root component
│   │   └── main.tsx            # Entry point
│   ├── package.json
│   ├── tsconfig.json
│   ├── vite.config.ts
│   ├── .env.example
│   └── Dockerfile
│
├── database/                   # Database files
│   ├── schema.sql              # Full database schema
│   ├── seed.sql                # Sample data
│   └── migrations/             # Migration files
│
├── nginx/                      # Nginx configuration
│   └── nginx.conf
│
├── docker-compose.yml          # Docker Compose config
│
├── docs/                       # Documentation
│   ├── ARCHITECTURE.md         # System architecture
│   ├── API_DOCUMENTATION.md    # REST API docs
│   ├── UI_UX_DESIGN.md         # UI/UX design specs
│   ├── WORKFLOWS.md            # Business workflows
│   └── DEPLOYMENT.md           # Deployment guide
│
└── README.md                   # This file
```

---

## 🚀 Getting Started

### Prerequisites

Ensure you have the following installed:

- **Node.js** 20.x or higher
- **npm** 10.x or higher
- **PostgreSQL** 14 or higher
- **Redis** 7.x or higher
- **Docker** & **Docker Compose** (for containerized deployment)

### Installation

#### 1. Clone the Repository

```bash
git clone https://github.com/your-org/Protei_SupportWeb.git
cd Protei_SupportWeb
```

#### 2. Install Dependencies

**Backend:**
```bash
cd backend
npm install
```

**Frontend:**
```bash
cd ../frontend
npm install
```

### Configuration

#### 1. Backend Configuration

Copy the example environment file and update with your values:

```bash
cd backend
cp .env.example .env
```

Edit `.env`:
```env
DB_HOST=localhost
DB_PORT=5432
DB_USERNAME=postgres
DB_PASSWORD=your_secure_password
DB_DATABASE=protei_supportweb

JWT_SECRET=your_super_secret_jwt_key_change_this_in_production

EMAIL_HOST=smtp.gmail.com
EMAIL_USER=your_email@gmail.com
EMAIL_PASSWORD=your_app_password

# ... other settings
```

#### 2. Frontend Configuration

```bash
cd ../frontend
cp .env.example .env
```

Edit `.env`:
```env
VITE_API_URL=http://localhost:5000/api/v1
VITE_WS_URL=ws://localhost:5000
```

#### 3. Database Setup

**Option A: Using Docker (Recommended)**

The Docker Compose setup automatically initializes the database with schema and seed data.

**Option B: Manual Setup**

Create the database:
```bash
createdb protei_supportweb
```

Run the schema and seed files:
```bash
psql -U postgres -d protei_supportweb -f database/schema.sql
psql -U postgres -d protei_supportweb -f database/seed.sql
```

---

## 🐳 Running with Docker

**The easiest way to run the entire stack:**

### 1. Start All Services

```bash
docker-compose up -d
```

This will start:
- PostgreSQL (port 5432)
- Redis (port 6379)
- MinIO (port 9000, console 9001)
- Backend API (port 5000)
- Frontend (port 3000)
- Nginx reverse proxy (port 80)

### 2. Access the Application

- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:5000/api/v1
- **API Docs (Swagger)**: http://localhost:5000/api/docs
- **MinIO Console**: http://localhost:9001

### 3. Default Credentials

**Admin User:**
- Email: `admin@protei.com`
- Password: `Password123!`

**MinIO:**
- User: `minio_admin`
- Password: `minio_password`

### 4. View Logs

```bash
# All services
docker-compose logs -f

# Specific service
docker-compose logs -f backend
docker-compose logs -f frontend
```

### 5. Stop Services

```bash
docker-compose down
```

To remove volumes (data will be lost):
```bash
docker-compose down -v
```

---

## 💻 Running Locally (Development)

### 1. Start PostgreSQL and Redis

**Option A: Using Docker**
```bash
docker-compose up -d postgres redis
```

**Option B: Local installation**
```bash
# Start PostgreSQL
pg_ctl start

# Start Redis
redis-server
```

### 2. Start Backend

```bash
cd backend
npm run start:dev
```

Backend will run on http://localhost:5000

API documentation available at http://localhost:5000/api/docs

### 3. Start Frontend

```bash
cd frontend
npm run dev
```

Frontend will run on http://localhost:3000

### 4. Access the Application

Open http://localhost:3000 in your browser.

Login with:
- Email: `admin@protei.com`
- Password: `Password123!`

---

## 📚 Documentation

Comprehensive documentation is available in the `/docs` folder:

| Document | Description |
|----------|-------------|
| [ARCHITECTURE.md](ARCHITECTURE.md) | System architecture, technology stack, design patterns |
| [API_DOCUMENTATION.md](API_DOCUMENTATION.md) | Complete REST API reference with examples |
| [UI_UX_DESIGN.md](UI_UX_DESIGN.md) | UI/UX design specifications and mockups |
| [WORKFLOWS.md](WORKFLOWS.md) | Business workflows, state diagrams, approval logic |
| [DEPLOYMENT.md](docs/DEPLOYMENT.md) | Production deployment guide |

---

## 📖 API Documentation

The API documentation is available via **Swagger UI** when the backend is running:

**URL**: http://localhost:5000/api/docs

### Quick API Examples

#### Authentication
```bash
# Login
curl -X POST http://localhost:5000/api/v1/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email": "admin@protei.com", "password": "Password123!"}'

# Get current user
curl -X GET http://localhost:5000/api/v1/auth/me \
  -H "Authorization: Bearer YOUR_ACCESS_TOKEN"
```

#### Tickets
```bash
# List tickets
curl -X GET http://localhost:5000/api/v1/tickets \
  -H "Authorization: Bearer YOUR_ACCESS_TOKEN"

# Create ticket
curl -X POST http://localhost:5000/api/v1/tickets \
  -H "Authorization: Bearer YOUR_ACCESS_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Network issue",
    "description": "Users cannot connect",
    "customerId": "uuid",
    "severity": "high",
    "type": "incident",
    "priority": "urgent"
  }'
```

See [API_DOCUMENTATION.md](API_DOCUMENTATION.md) for complete API reference.

---

## 🗄️ Database

### Schema

The complete database schema is in [database/schema.sql](database/schema.sql).

**Main Tables:**
- `users` - System users
- `customers` - Customer organizations
- `projects` - Customer projects
- `tickets` - Support tickets
- `tasks` - Internal tasks
- `operations` - Change operations
- `documents` - Document repository
- `evaluations` - Team evaluations
- `activities` - Activity logs
- `notifications` - User notifications

### Migrations

Using TypeORM migrations:

```bash
# Generate migration
npm run migration:generate -- -n MigrationName

# Run migrations
npm run migration:run

# Revert migration
npm run migration:revert
```

### Seed Data

Sample data is provided in [database/seed.sql](database/seed.sql).

Includes:
- 12 users (Admin, Managers, Team Leaders, Engineers)
- 5 customers with contacts
- 4 projects
- Sample tickets, tasks, operations
- Documents
- Evaluations

---

## 🚢 Deployment

### Production Deployment

See [docs/DEPLOYMENT.md](docs/DEPLOYMENT.md) for detailed production deployment guide.

**Quick summary:**

1. **Environment Setup**
   - Use production `.env` files
   - Set `NODE_ENV=production`
   - Use strong secrets for `JWT_SECRET`, `DB_PASSWORD`
   - Enable HTTPS

2. **Database**
   - Use managed PostgreSQL (AWS RDS, Azure Database, etc.)
   - Enable backups
   - Set up read replicas if needed

3. **Backend**
   - Build: `npm run build`
   - Run with PM2: `pm2 start dist/main.js`
   - Or use Docker in production mode

4. **Frontend**
   - Build: `npm run build`
   - Serve with Nginx
   - Enable gzip compression
   - Set up CDN (CloudFront, Cloudflare)

5. **Monitoring**
   - Set up logging (CloudWatch, ELK stack)
   - Enable health checks
   - Configure alerts

6. **Security**
   - HTTPS only
   - Rate limiting
   - CORS configuration
   - Helmet.js security headers
   - Regular security updates

---

## 🧪 Testing

### Backend Tests

```bash
cd backend

# Unit tests
npm run test

# E2E tests
npm run test:e2e

# Test coverage
npm run test:cov
```

### Frontend Tests

```bash
cd frontend

# Unit tests
npm run test

# E2E tests (Playwright)
npm run test:e2e
```

---

## 🎨 UI/UX Design

The application features a **modern, creative, out-of-the-box UI** with:

- **Material Design 3** principles
- **Dark mode** support
- **Real-time updates** via WebSocket
- **Chat-style ticket interface** (like Slack)
- **Kanban board** with drag & drop
- **Interactive dashboards** with charts
- **Mobile-responsive** design
- **Micro-interactions** and animations

See [UI_UX_DESIGN.md](UI_UX_DESIGN.md) for detailed design specifications.

---

## 🔐 User Roles & Permissions

### Role Hierarchy
```
Admin (Super User)
  └── Manager
      └── Team Leader
          ├── L2 Engineer
          └── L1/NOC Engineer
  └── Viewer (Read-only)
```

### Permission Matrix

See [ARCHITECTURE.md](ARCHITECTURE.md) for complete permission matrix.

**Key Permissions:**
- **Admin**: Full access to everything
- **Manager**: Approve operations, manage users, view all data
- **Team Leader**: Approve operations (TL level), assign tickets/tasks
- **L2 Engineer**: Handle tickets, execute operations
- **L1 Engineer**: Create tickets, update assigned tickets
- **Viewer**: Read-only access

---

## 🤝 Contributing

We welcome contributions! Please follow these steps:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

### Coding Standards

- **TypeScript**: Follow TypeScript best practices
- **Linting**: Run `npm run lint` before committing
- **Formatting**: Use Prettier (run `npm run format`)
- **Commits**: Use conventional commit messages
- **Tests**: Add tests for new features

---

## 📝 License

This project is licensed under the **MIT License** - see the [LICENSE](LICENSE) file for details.

---

## 👥 Authors & Contributors

- **Development Team** - Initial work - [Protei](https://github.com/protei)

---

## 🙏 Acknowledgments

- NestJS community
- React community
- Material-UI team
- All open-source contributors

---

## 📞 Support

For support and questions:

- **Documentation**: See `/docs` folder
- **Issues**: [GitHub Issues](https://github.com/your-org/Protei_SupportWeb/issues)
- **Email**: support@protei.com
- **Slack**: [Join our Slack](https://protei.slack.com)

---

## 🗺️ Roadmap

### Version 1.0 (Current)
- ✅ Complete ticket management
- ✅ Task management with Kanban
- ✅ Operation/change management
- ✅ Team evaluations
- ✅ Document repository
- ✅ Reports & analytics

### Version 1.1 (Q1 2026)
- 🔲 Mobile app (React Native)
- 🔲 AI-powered ticket auto-classification
- 🔲 Predictive SLA breach alerts
- 🔲 Advanced analytics with ML
- 🔲 Chatbot for common queries

### Version 1.2 (Q2 2026)
- 🔲 Customer portal (self-service)
- 🔲 Knowledge base system
- 🔲 Integrations (Slack, JIRA, Teams)
- 🔲 Voice/video call support
- 🔲 Advanced workflow automation

---

## 📊 System Requirements

### Minimum Requirements
- **CPU**: 2 cores
- **RAM**: 4 GB
- **Storage**: 20 GB
- **OS**: Linux, macOS, Windows (with WSL)

### Recommended for Production
- **CPU**: 4+ cores
- **RAM**: 8+ GB
- **Storage**: 100+ GB SSD
- **OS**: Linux (Ubuntu 22.04 LTS recommended)

---

## 🌐 Browser Support

- Chrome (latest 2 versions)
- Firefox (latest 2 versions)
- Safari (latest 2 versions)
- Edge (latest 2 versions)

---

**Built with ❤️ by the Protei Team**

[⬆ Back to top](#protei_supportweb)
