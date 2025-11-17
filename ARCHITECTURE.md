# Protei_SupportWeb - System Architecture

## 1. SYSTEM OVERVIEW

**Protei_SupportWeb** is an enterprise-grade web platform for managing technical support teams, operations, and customer relationships.

### 1.1 Technology Stack

#### Backend
- **Framework**: NestJS (Node.js + TypeScript)
- **API**: RESTful API with OpenAPI/Swagger documentation
- **Authentication**: JWT-based authentication with refresh tokens
- **Authorization**: Role-Based Access Control (RBAC)
- **ORM**: TypeORM with PostgreSQL
- **Validation**: class-validator + class-transformer
- **File Upload**: Multer with S3/local storage
- **Email**: NodeMailer
- **Caching**: Redis
- **Logging**: Winston + Morgan
- **Real-time**: Socket.IO for chat and notifications

#### Frontend
- **Framework**: React 18+ with TypeScript
- **State Management**: Redux Toolkit + RTK Query
- **Routing**: React Router v6
- **UI Library**: Material-UI (MUI) + Custom components
- **Charts**: Recharts + Chart.js
- **Forms**: React Hook Form + Yup validation
- **Tables**: TanStack Table (React Table v8)
- **Drag & Drop**: @dnd-kit for Kanban boards
- **Real-time**: Socket.IO client
- **File Upload**: React Dropzone
- **Rich Text**: TipTap editor
- **Date**: date-fns
- **Icons**: Material Icons + Lucide React

#### Database
- **Primary**: PostgreSQL 14+
- **Schema**: Normalized relational design
- **Migrations**: TypeORM migrations
- **Indexes**: Optimized for query performance
- **Full-text Search**: PostgreSQL tsvector

#### Infrastructure
- **Containerization**: Docker + Docker Compose
- **Reverse Proxy**: Nginx
- **Cache**: Redis
- **File Storage**: Local/S3-compatible (MinIO)
- **Process Manager**: PM2 (production)

### 1.2 Architecture Pattern

**Three-Tier Architecture**:
1. **Presentation Layer** (React Frontend)
2. **Application Layer** (NestJS Backend)
3. **Data Layer** (PostgreSQL + Redis)

**Backend Architecture**: Modular Monolith with clear domain boundaries
- Auth Module
- Users Module
- Customers Module
- Projects Module
- Tickets Module
- Tasks Module
- Operations Module
- Documents Module
- Evaluations Module
- Activities Module
- Notifications Module
- Reports Module

---

## 2. USER ROLES & PERMISSIONS

### 2.1 Role Hierarchy

```
Admin (Super User)
  └── Manager
      └── Team Leader
          ├── L2 Engineer
          └── L1/NOC Engineer
  └── Viewer (Read-only)
```

### 2.2 Permission Matrix

| Permission | Admin | Manager | Team Leader | L2 Engineer | L1/NOC | Viewer |
|------------|-------|---------|-------------|-------------|--------|--------|
| **Users** |
| Create Users | ✓ | ✓ | ✗ | ✗ | ✗ | ✗ |
| Edit Users | ✓ | ✓ | ✗ | ✗ | ✗ | ✗ |
| Delete Users | ✓ | ✗ | ✗ | ✗ | ✗ | ✗ |
| View Users | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ |
| **Customers** |
| Create/Edit Customers | ✓ | ✓ | ✓ | ✗ | ✗ | ✗ |
| View Customers | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ |
| **Projects** |
| Create Projects | ✓ | ✓ | ✓ | ✗ | ✗ | ✗ |
| Edit Projects | ✓ | ✓ | ✓ | ✗ | ✗ | ✗ |
| View Projects | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ |
| **Tickets** |
| Create Tickets | ✓ | ✓ | ✓ | ✓ | ✓ | ✗ |
| Assign Tickets | ✓ | ✓ | ✓ | ✗ | ✗ | ✗ |
| Edit Own Tickets | ✓ | ✓ | ✓ | ✓ | ✓ | ✗ |
| Edit All Tickets | ✓ | ✓ | ✓ | ✗ | ✗ | ✗ |
| Close Tickets | ✓ | ✓ | ✓ | ✗ | ✗ | ✗ |
| View Tickets | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ |
| **Tasks** |
| Create Tasks | ✓ | ✓ | ✓ | ✗ | ✗ | ✗ |
| Assign Tasks | ✓ | ✓ | ✓ | ✗ | ✗ | ✗ |
| Update Own Tasks | ✓ | ✓ | ✓ | ✓ | ✓ | ✗ |
| View Tasks | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ |
| **Operations** |
| Create Operations | ✓ | ✓ | ✓ | ✓ | ✓ | ✗ |
| Approve as TL | ✓ | ✓ | ✓ | ✗ | ✗ | ✗ |
| Approve as Manager | ✓ | ✓ | ✗ | ✗ | ✗ | ✗ |
| Execute Operations | ✓ | ✓ | ✓ | ✓ | ✓ | ✗ |
| View Operations | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ |
| **Documents** |
| Upload Documents | ✓ | ✓ | ✓ | ✓ | ✓ | ✗ |
| Edit Documents | ✓ | ✓ | ✓ | ✗ | ✗ | ✗ |
| Delete Documents | ✓ | ✓ | ✗ | ✗ | ✗ | ✗ |
| View Documents | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ |
| **Evaluations** |
| Create Evaluations | ✓ | ✓ | ✗ | ✗ | ✗ | ✗ |
| View Own Evaluation | ✓ | ✓ | ✓ | ✓ | ✓ | ✗ |
| View Team Evaluations | ✓ | ✓ | ✓ | ✗ | ✗ | ✗ |
| View All Evaluations | ✓ | ✓ | ✗ | ✗ | ✗ | ✗ |
| **Reports** |
| Generate Reports | ✓ | ✓ | ✓ | ✗ | ✗ | ✗ |
| Export Reports | ✓ | ✓ | ✓ | ✗ | ✗ | ✗ |
| View Reports | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ |
| **Audit Logs** |
| View Audit Logs | ✓ | ✓ | ✗ | ✗ | ✗ | ✗ |

---

## 3. CORE MODULES

### 3.1 Authentication & Authorization Module
- JWT-based authentication
- Access tokens (15 min expiry) + Refresh tokens (7 days)
- Password hashing (bcrypt)
- Role-based permissions
- Session management
- Password reset flow
- Email verification

### 3.2 User Management Module
- User CRUD operations
- Role assignment
- User profiles with avatar
- Team hierarchy tracking
- User status (active/inactive/suspended)
- Activity tracking per user

### 3.3 Customer Management Module
- Customer profiles
- Multiple contacts per customer
- SLA configurations
- Custom fields
- Customer documents
- Customer portal access (future)
- Customer satisfaction tracking

### 3.4 Project Management Module
- Project lifecycle management
- Customer association
- Timeline/Gantt view
- Milestones tracking
- Team assignment
- Document linking
- Ticket/Operation linking
- Project status workflow
- Budget tracking (optional)

### 3.5 Ticket Management Module
**Creative Features**:
- Real-time chat interface inside tickets
- AI-powered suggestion engine (similar tickets, solutions)
- Auto-assignment based on workload balancing
- SLA countdown with visual alerts
- Customer happiness score
- Difficulty rating
- Rich media attachments
- Knowledge base linking
- Email integration (ticket creation from email)

**Workflow**:
```
New → Open → Assigned → In Progress → Pending Customer → Pending Internal → Resolved → Closed
```

**Fields**:
- Title, Description
- Customer, Project
- Severity (Critical, High, Medium, Low)
- Type (Incident, Request, Problem, Change)
- Priority (Urgent, High, Normal, Low)
- Status
- Assigned Engineer
- SLA (Response Time, Resolution Time)
- Tags
- Custom fields

### 3.6 Task Management Module
**Internal task tracking system**:
- Kanban board view
- Sprint/iteration support
- Task dependencies
- Subtasks
- Time tracking
- Checklists
- Comments
- File attachments
- Recurring tasks
- Templates

**Status**:
```
To Do → In Progress → Review → Done
```

### 3.7 Operation/Change Management Module
**MOP (Method of Procedure) with approval workflow**:

**Fields**:
- Operation title & description
- Customer & affected systems
- Scheduled date/time window
- Expected outage duration
- Risk level (Low, Medium, High, Critical)
- Pre-checks
- Detailed execution steps
- Rollback procedures
- Validation/verification steps
- Attachments (MOP documents)
- Approval chain

**Workflow**:
```
Draft → Submitted → TL Review → TL Approved → Manager Review → Manager Approved → Scheduled → In Progress → Completed/Failed/Rolled Back
```

**Features**:
- Step-by-step execution tracking
- Timer per step
- Real-time status updates
- Post-operation report
- Lessons learned

### 3.8 Document Center Module
**Enterprise document repository**:

**Categories**:
- HLD (High-Level Design)
- LLD (Low-Level Design)
- SOP (Standard Operating Procedure)
- RCA (Root Cause Analysis)
- Manuals
- Templates
- Policies
- Architecture Diagrams

**Features**:
- Version control
- Full-text search
- Tag-based organization
- Document preview (PDF, images, text)
- Access control per document
- Download tracking
- Document linking to tickets/projects/operations
- Expiry date tracking
- Review/approval workflow

### 3.9 Team Evaluation Module
**Comprehensive performance management**:

**KPIs Tracked**:
- Tickets handled (count)
- Tickets resolved (count)
- Average resolution time
- SLA compliance rate (%)
- Tasks completed
- Operations executed successfully
- Documents contributed
- Customer satisfaction score
- Peer review score
- Activity/productivity score
- Attendance (manual input)

**Evaluation Period**: Monthly/Quarterly

**Process**:
1. Engineer self-evaluation
2. Team Leader review & scoring
3. Manager review & final approval
4. Score calculation (weighted average)
5. Feedback session notes
6. Performance improvement plan (if needed)

**Dashboard Features**:
- Top performers leaderboard
- Team comparison charts
- Trend analysis
- Productivity heatmap
- Skills matrix

### 3.10 Activity Tracking Module
**Comprehensive audit trail**:

**Tracked Activities**:
- User login/logout
- Ticket created/updated/closed
- Task created/updated/completed
- Operation submitted/approved/executed
- Document uploaded/downloaded/edited
- Comment added
- Status changes
- Assignment changes
- File attachments
- System configuration changes

**Display**:
- User activity timeline
- Team activity feed
- Real-time activity stream
- Activity reports
- Audit logs (immutable)

### 3.11 Dashboard & Analytics Module
**Real-time insights**:

**Widgets**:
- Tickets summary (by status, severity, type)
- Tasks summary (by status, assignee)
- Operations pending approval
- SLA compliance gauge
- Team workload distribution
- Recent activity feed
- Upcoming operations calendar
- Customer satisfaction trend
- Top performers
- Critical alerts
- Evaluation KPIs
- System health

**Reports**:
- Ticket reports (various filters)
- Task reports
- Operation reports
- Team performance reports
- Customer reports
- SLA compliance reports
- Time tracking reports
- Export formats: Excel, CSV, PDF

### 3.12 Notification Module
**Multi-channel notifications**:

**Channels**:
- In-app notifications (real-time)
- Email notifications
- Browser push notifications

**Triggers**:
- Ticket assigned to you
- Ticket status changed
- SLA breach warning
- Task assigned/due soon
- Operation requires approval
- Operation scheduled reminder
- New comment on your ticket/task
- Evaluation completed
- Document shared with you
- @mentions in comments

---

## 4. DATABASE DESIGN PRINCIPLES

### 4.1 Design Patterns
- Normalized design (3NF)
- Soft deletes (deleted_at column)
- Audit columns (created_at, updated_at, created_by, updated_by)
- UUID primary keys for distributed systems
- Composite indexes for query optimization
- Foreign key constraints for referential integrity
- Enum types for status fields
- JSONB columns for flexible metadata
- Full-text search indexes

### 4.2 Relationships
- Users → Roles (Many-to-Many)
- Customers → Projects (One-to-Many)
- Projects → Tickets (One-to-Many)
- Projects → Operations (One-to-Many)
- Tickets → Comments (One-to-Many)
- Tasks → Subtasks (One-to-Many)
- Operations → Approvals (One-to-Many)
- Documents → Multiple entities (Polymorphic)
- Activities → Users (Many-to-One)

---

## 5. API DESIGN PRINCIPLES

### 5.1 RESTful Standards
- Resource-based URLs
- HTTP methods (GET, POST, PUT, PATCH, DELETE)
- Status codes (200, 201, 400, 401, 403, 404, 500)
- Pagination (page, limit, cursor-based)
- Filtering & Sorting
- Search capabilities
- Versioning (v1 prefix)

### 5.2 Response Format
```json
{
  "success": true,
  "data": { ... },
  "meta": {
    "page": 1,
    "limit": 20,
    "total": 100
  },
  "timestamp": "2025-11-17T10:00:00Z"
}
```

### 5.3 Error Format
```json
{
  "success": false,
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "Validation failed",
    "details": [
      {
        "field": "email",
        "message": "Email is required"
      }
    ]
  },
  "timestamp": "2025-11-17T10:00:00Z"
}
```

---

## 6. SECURITY CONSIDERATIONS

### 6.1 Authentication & Authorization
- JWT tokens with expiration
- Refresh token rotation
- Password complexity requirements
- Rate limiting on auth endpoints
- Account lockout after failed attempts
- IP whitelisting (optional)
- Two-factor authentication (future)

### 6.2 Data Security
- Input validation & sanitization
- SQL injection prevention (ORM)
- XSS prevention
- CSRF protection
- Encrypted sensitive data
- Secure file uploads (virus scanning)
- HTTPS only
- CORS configuration

### 6.3 API Security
- JWT validation on all protected routes
- Role-based middleware
- Request rate limiting
- API key authentication (for integrations)
- Audit logging

---

## 7. SCALABILITY & PERFORMANCE

### 7.1 Backend Optimization
- Database query optimization
- Redis caching (frequently accessed data)
- Connection pooling
- Async operations
- Background jobs (Bull queue)
- CDN for static assets
- Compression (gzip)

### 7.2 Frontend Optimization
- Code splitting
- Lazy loading
- Memoization
- Virtual scrolling for large lists
- Image optimization
- Service workers (future PWA)
- Bundle size optimization

---

## 8. DEPLOYMENT ARCHITECTURE

```
                    ┌─────────────┐
                    │   Nginx     │
                    │ (Port 80/443)│
                    └──────┬──────┘
                           │
              ┌────────────┴────────────┐
              │                         │
         ┌────▼─────┐            ┌─────▼────┐
         │  React   │            │  NestJS  │
         │ Frontend │            │ Backend  │
         │ (Port 3000)│          │ (Port 5000)│
         └──────────┘            └─────┬────┘
                                       │
                           ┌───────────┼───────────┐
                           │           │           │
                      ┌────▼───┐  ┌───▼────┐ ┌───▼────┐
                      │PostgreSQL│  │ Redis │ │ MinIO  │
                      │(Port 5432)│  │(Port  │ │(S3)    │
                      │          │  │ 6379) │ │        │
                      └──────────┘  └───────┘ └────────┘
```

---

## 9. FUTURE ENHANCEMENTS

1. **Mobile App** (React Native)
2. **AI Features**:
   - Ticket auto-classification
   - Predictive SLA breach
   - Chatbot for common queries
   - Smart ticket routing
3. **Integrations**:
   - Slack/Teams notifications
   - JIRA sync
   - Email ticketing
   - Monitoring tools (Nagios, Zabbix)
4. **Advanced Analytics**:
   - Machine learning predictions
   - Anomaly detection
   - Sentiment analysis on customer feedback
5. **Customer Portal**:
   - Self-service ticket creation
   - Knowledge base
   - Status tracking
6. **Voice/Video**:
   - Integrated video calls for support
   - Voice notes in tickets

---

## 10. TECH STACK SUMMARY

| Layer | Technology |
|-------|------------|
| Frontend | React + TypeScript + MUI |
| Backend | NestJS + TypeScript |
| Database | PostgreSQL |
| Cache | Redis |
| Storage | MinIO (S3-compatible) |
| Real-time | Socket.IO |
| Container | Docker |
| Proxy | Nginx |
| Process | PM2 |

---

**End of Architecture Document**
