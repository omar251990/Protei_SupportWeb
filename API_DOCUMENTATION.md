# Protei_SupportWeb - REST API Documentation

## Base URL
```
Production: https://api.supportweb.protei.com/api/v1
Development: http://localhost:5000/api/v1
```

## Authentication
All protected endpoints require a Bearer token in the Authorization header:
```
Authorization: Bearer <access_token>
```

## Response Format

### Success Response
```json
{
  "success": true,
  "data": { ... },
  "meta": {
    "page": 1,
    "limit": 20,
    "total": 100,
    "totalPages": 5
  },
  "timestamp": "2025-11-17T10:00:00Z"
}
```

### Error Response
```json
{
  "success": false,
  "error": {
    "code": "ERROR_CODE",
    "message": "Human readable error message",
    "details": [ ... ]
  },
  "timestamp": "2025-11-17T10:00:00Z"
}
```

## Pagination
All list endpoints support pagination:
- `page` (default: 1)
- `limit` (default: 20, max: 100)

## Filtering & Sorting
- `sort`: Field name (prefix with `-` for descending, e.g., `-createdAt`)
- `filter[field]`: Filter by field value

---

# Authentication Endpoints

## POST /auth/register
Register a new user (admin only)

**Request:**
```json
{
  "email": "user@example.com",
  "password": "SecurePassword123!",
  "firstName": "John",
  "lastName": "Doe",
  "role": "l2_engineer",
  "phone": "+1-555-0123",
  "department": "Support",
  "jobTitle": "Support Engineer",
  "teamLeaderId": "uuid",
  "managerId": "uuid"
}
```

**Response:** `201 Created`
```json
{
  "success": true,
  "data": {
    "id": "uuid",
    "email": "user@example.com",
    "firstName": "John",
    "lastName": "Doe",
    "role": "l2_engineer",
    "status": "active"
  }
}
```

## POST /auth/login
Authenticate user and get tokens

**Request:**
```json
{
  "email": "user@example.com",
  "password": "SecurePassword123!"
}
```

**Response:** `200 OK`
```json
{
  "success": true,
  "data": {
    "accessToken": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
    "refreshToken": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
    "expiresIn": 900,
    "user": {
      "id": "uuid",
      "email": "user@example.com",
      "firstName": "John",
      "lastName": "Doe",
      "role": "l2_engineer",
      "avatarUrl": "https://..."
    }
  }
}
```

## POST /auth/refresh
Refresh access token

**Request:**
```json
{
  "refreshToken": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
}
```

**Response:** `200 OK`
```json
{
  "success": true,
  "data": {
    "accessToken": "new_token...",
    "expiresIn": 900
  }
}
```

## POST /auth/logout
Logout and revoke refresh token

**Headers:** `Authorization: Bearer <token>`

**Response:** `200 OK`

## POST /auth/forgot-password
Request password reset

**Request:**
```json
{
  "email": "user@example.com"
}
```

**Response:** `200 OK`

## POST /auth/reset-password
Reset password with token

**Request:**
```json
{
  "token": "reset_token",
  "newPassword": "NewSecurePassword123!"
}
```

**Response:** `200 OK`

## GET /auth/me
Get current user profile

**Headers:** `Authorization: Bearer <token>`

**Response:** `200 OK`
```json
{
  "success": true,
  "data": {
    "id": "uuid",
    "email": "user@example.com",
    "firstName": "John",
    "lastName": "Doe",
    "role": "l2_engineer",
    "status": "active",
    "department": "Support",
    "teamLeader": {
      "id": "uuid",
      "fullName": "Mike Thompson"
    },
    "manager": {
      "id": "uuid",
      "fullName": "John Manager"
    }
  }
}
```

---

# User Management Endpoints

## GET /users
List all users (with pagination, filtering, sorting)

**Query Parameters:**
- `page=1`
- `limit=20`
- `sort=-createdAt`
- `filter[role]=l2_engineer`
- `filter[status]=active`
- `search=john` (search by name or email)

**Response:** `200 OK`
```json
{
  "success": true,
  "data": [
    {
      "id": "uuid",
      "email": "user@example.com",
      "firstName": "John",
      "lastName": "Doe",
      "fullName": "John Doe",
      "role": "l2_engineer",
      "status": "active",
      "department": "Support",
      "jobTitle": "Support Engineer",
      "avatarUrl": "https://...",
      "createdAt": "2025-01-15T10:00:00Z"
    }
  ],
  "meta": {
    "page": 1,
    "limit": 20,
    "total": 50,
    "totalPages": 3
  }
}
```

## GET /users/:id
Get user by ID

**Response:** `200 OK`

## POST /users
Create new user (admin/manager only)

**Request:** Same as register

## PUT /users/:id
Update user

**Request:**
```json
{
  "firstName": "John Updated",
  "phone": "+1-555-9999",
  "status": "inactive"
}
```

**Response:** `200 OK`

## DELETE /users/:id
Soft delete user

**Response:** `200 OK`

## GET /users/:id/team
Get user's team members (if team leader)

**Response:** `200 OK`

## GET /users/:id/activity
Get user's recent activity

**Response:** `200 OK`

## GET /users/:id/statistics
Get user's performance statistics

**Response:** `200 OK`
```json
{
  "success": true,
  "data": {
    "ticketsHandled": 45,
    "ticketsResolved": 43,
    "tasksCompleted": 12,
    "operationsExecuted": 8,
    "slaComplianceRate": 95.6,
    "avgResolutionTimeHours": 18.5,
    "customerSatisfactionAvg": 4.5
  }
}
```

---

# Customer Management Endpoints

## GET /customers
List all customers

**Query Parameters:**
- `page`, `limit`, `sort`
- `filter[status]=active`
- `search=acme`

**Response:** `200 OK`
```json
{
  "success": true,
  "data": [
    {
      "id": "uuid",
      "name": "Acme Corporation",
      "code": "ACME",
      "industry": "Technology",
      "website": "https://acme.com",
      "city": "New York",
      "country": "USA",
      "slaResponseTimeHours": 2,
      "slaResolutionTimeHours": 8,
      "status": "active",
      "accountManager": {
        "id": "uuid",
        "fullName": "John Manager"
      },
      "createdAt": "2025-01-10T10:00:00Z"
    }
  ],
  "meta": { ... }
}
```

## GET /customers/:id
Get customer by ID (includes contacts)

**Response:** `200 OK`
```json
{
  "success": true,
  "data": {
    "id": "uuid",
    "name": "Acme Corporation",
    "code": "ACME",
    "contacts": [
      {
        "id": "uuid",
        "name": "Tom Anderson",
        "email": "tom@acme.com",
        "phone": "+1-212-555-1001",
        "isPrimary": true,
        "isTechnical": true
      }
    ],
    "projects": [ ... ],
    "activeTickets": 5,
    "totalTickets": 150
  }
}
```

## POST /customers
Create customer

**Request:**
```json
{
  "name": "New Customer Inc",
  "code": "NEWCUST",
  "industry": "Finance",
  "website": "https://newcust.com",
  "address": "123 Main St",
  "city": "Boston",
  "country": "USA",
  "slaResponseTimeHours": 4,
  "slaResolutionTimeHours": 24,
  "accountManagerId": "uuid"
}
```

**Response:** `201 Created`

## PUT /customers/:id
Update customer

## DELETE /customers/:id
Soft delete customer

## POST /customers/:id/contacts
Add contact to customer

**Request:**
```json
{
  "name": "Jane Smith",
  "email": "jane@customer.com",
  "phone": "+1-555-0123",
  "position": "IT Manager",
  "isPrimary": false,
  "isTechnical": true
}
```

**Response:** `201 Created`

## PUT /customers/:id/contacts/:contactId
Update contact

## DELETE /customers/:id/contacts/:contactId
Delete contact

---

# Project Management Endpoints

## GET /projects
List all projects

**Query Parameters:**
- `filter[status]=active`
- `filter[customerId]=uuid`
- `search=network`

**Response:** `200 OK`
```json
{
  "success": true,
  "data": [
    {
      "id": "uuid",
      "name": "Network Infrastructure Upgrade",
      "code": "ACME-NET-2025",
      "description": "...",
      "status": "active",
      "customer": {
        "id": "uuid",
        "name": "Acme Corporation"
      },
      "startDate": "2025-01-15",
      "endDate": "2025-06-30",
      "completionPercentage": 45,
      "projectManager": {
        "id": "uuid",
        "fullName": "John Manager"
      },
      "teamLeader": {
        "id": "uuid",
        "fullName": "Mike Thompson"
      },
      "teamSize": 5,
      "openTickets": 3,
      "createdAt": "2025-01-05T10:00:00Z"
    }
  ],
  "meta": { ... }
}
```

## GET /projects/:id
Get project details (includes milestones, team, tickets)

**Response:** `200 OK`

## POST /projects
Create project

**Request:**
```json
{
  "customerId": "uuid",
  "name": "New Project",
  "code": "CUST-PROJ-2025",
  "description": "Project description",
  "status": "planning",
  "startDate": "2025-02-01",
  "endDate": "2025-08-31",
  "projectManagerId": "uuid",
  "teamLeaderId": "uuid",
  "budget": 50000.00
}
```

**Response:** `201 Created`

## PUT /projects/:id
Update project

## DELETE /projects/:id
Soft delete project

## POST /projects/:id/milestones
Add milestone

**Request:**
```json
{
  "title": "Phase 1 Complete",
  "description": "...",
  "dueDate": "2025-03-31"
}
```

## PUT /projects/:id/milestones/:milestoneId
Update milestone

## POST /projects/:id/milestones/:milestoneId/complete
Mark milestone as completed

## POST /projects/:id/team
Add team member

**Request:**
```json
{
  "userId": "uuid",
  "role": "Network Engineer"
}
```

## DELETE /projects/:id/team/:userId
Remove team member

## GET /projects/:id/timeline
Get project timeline (Gantt data)

**Response:** `200 OK`
```json
{
  "success": true,
  "data": {
    "milestones": [ ... ],
    "tickets": [ ... ],
    "operations": [ ... ]
  }
}
```

---

# Ticket Management Endpoints

## GET /tickets
List all tickets

**Query Parameters:**
- `filter[status]=open,in_progress`
- `filter[severity]=critical,high`
- `filter[assignedTo]=uuid`
- `filter[customerId]=uuid`
- `filter[projectId]=uuid`
- `search=network`
- `slaBreached=true`

**Response:** `200 OK`
```json
{
  "success": true,
  "data": [
    {
      "id": "uuid",
      "ticketNumber": "TKT-202511-00001",
      "title": "Network connectivity issue",
      "description": "...",
      "status": "in_progress",
      "severity": "high",
      "type": "incident",
      "priority": "urgent",
      "customer": {
        "id": "uuid",
        "name": "Acme Corporation"
      },
      "project": {
        "id": "uuid",
        "name": "Network Upgrade"
      },
      "assignedTo": {
        "id": "uuid",
        "fullName": "David Chen"
      },
      "createdBy": {
        "id": "uuid",
        "fullName": "Emily Brown"
      },
      "slaResponseDue": "2025-11-17T14:00:00Z",
      "slaResolutionDue": "2025-11-17T18:00:00Z",
      "slaStatus": "at_risk",
      "tags": ["network", "connectivity"],
      "commentCount": 5,
      "createdAt": "2025-11-17T12:00:00Z",
      "updatedAt": "2025-11-17T13:30:00Z"
    }
  ],
  "meta": { ... }
}
```

## GET /tickets/:id
Get ticket details (includes comments, attachments, watchers)

**Response:** `200 OK`
```json
{
  "success": true,
  "data": {
    "id": "uuid",
    "ticketNumber": "TKT-202511-00001",
    "title": "...",
    "description": "...",
    "status": "in_progress",
    "severity": "high",
    "type": "incident",
    "priority": "urgent",
    "customer": { ... },
    "project": { ... },
    "assignedTo": { ... },
    "createdBy": { ... },
    "slaResponseDue": "...",
    "slaResolutionDue": "...",
    "respondedAt": "...",
    "difficultyRating": 4,
    "customerSatisfactionScore": null,
    "tags": ["network", "connectivity"],
    "comments": [
      {
        "id": "uuid",
        "user": {
          "id": "uuid",
          "fullName": "David Chen",
          "avatarUrl": "..."
        },
        "comment": "Investigated the issue...",
        "isInternal": true,
        "isSolution": false,
        "createdAt": "2025-11-17T12:30:00Z"
      }
    ],
    "attachments": [
      {
        "id": "uuid",
        "fileName": "screenshot.png",
        "fileSize": 123456,
        "mimeType": "image/png",
        "uploadedBy": { ... },
        "createdAt": "..."
      }
    ],
    "watchers": [ ... ],
    "relatedTickets": [ ... ],
    "timeline": [ ... ]
  }
}
```

## POST /tickets
Create ticket

**Request:**
```json
{
  "title": "Network issue in Building A",
  "description": "Detailed description...",
  "customerId": "uuid",
  "projectId": "uuid",
  "severity": "high",
  "type": "incident",
  "priority": "urgent",
  "tags": ["network", "urgent"]
}
```

**Response:** `201 Created`

## PUT /tickets/:id
Update ticket

**Request:**
```json
{
  "status": "in_progress",
  "assignedTo": "uuid",
  "difficultyRating": 3
}
```

## POST /tickets/:id/assign
Assign ticket

**Request:**
```json
{
  "assignedTo": "uuid"
}
```

## POST /tickets/:id/close
Close ticket

**Request:**
```json
{
  "resolution": "Issue resolved by replacing switch",
  "customerSatisfactionScore": 5
}
```

## POST /tickets/:id/reopen
Reopen closed ticket

## POST /tickets/:id/comments
Add comment to ticket

**Request:**
```json
{
  "comment": "Updated network configuration...",
  "isInternal": false,
  "isSolution": false
}
```

## POST /tickets/:id/attachments
Upload attachment

**Request:** `multipart/form-data`
- `file`: File upload

## DELETE /tickets/:id/attachments/:attachmentId
Delete attachment

## POST /tickets/:id/watchers
Add watcher

**Request:**
```json
{
  "userId": "uuid"
}
```

## DELETE /tickets/:id/watchers/:userId
Remove watcher

## POST /tickets/:id/time-log
Log time spent on ticket

**Request:**
```json
{
  "startedAt": "2025-11-17T13:00:00Z",
  "endedAt": "2025-11-17T15:30:00Z",
  "description": "Troubleshooting network issue"
}
```

## GET /tickets/:id/suggestions
Get AI-powered suggestions (similar tickets, solutions)

**Response:** `200 OK`
```json
{
  "success": true,
  "data": {
    "similarTickets": [
      {
        "ticketNumber": "TKT-202510-00234",
        "title": "Similar network issue",
        "similarity": 0.87,
        "resolution": "..."
      }
    ],
    "suggestedAssignee": {
      "id": "uuid",
      "fullName": "David Chen",
      "reason": "Handled 15 similar tickets with 95% success rate"
    },
    "relatedDocuments": [ ... ]
  }
}
```

---

# Task Management Endpoints

## GET /tasks
List all tasks

**Query Parameters:**
- `filter[status]=todo,in_progress`
- `filter[assignedTo]=uuid`
- `filter[projectId]=uuid`
- `filter[priority]=urgent,high`

**Response:** `200 OK`
```json
{
  "success": true,
  "data": [
    {
      "id": "uuid",
      "taskNumber": "TSK-202511-00001",
      "title": "Create network documentation",
      "description": "...",
      "status": "in_progress",
      "priority": "high",
      "assignedTo": {
        "id": "uuid",
        "fullName": "Maria Garcia"
      },
      "project": {
        "id": "uuid",
        "name": "Network Upgrade"
      },
      "dueDate": "2025-11-20T23:59:59Z",
      "estimatedHours": 8.0,
      "actualHours": 4.5,
      "completionPercentage": 60,
      "subtaskCount": 5,
      "completedSubtasks": 3,
      "commentCount": 2,
      "createdAt": "2025-11-15T10:00:00Z"
    }
  ],
  "meta": { ... }
}
```

## GET /tasks/:id
Get task details

## POST /tasks
Create task

**Request:**
```json
{
  "title": "Update firewall documentation",
  "description": "...",
  "status": "todo",
  "priority": "normal",
  "assignedTo": "uuid",
  "projectId": "uuid",
  "ticketId": "uuid",
  "dueDate": "2025-11-25T23:59:59Z",
  "estimatedHours": 4.0,
  "tags": ["documentation", "firewall"]
}
```

## PUT /tasks/:id
Update task

## DELETE /tasks/:id
Delete task

## POST /tasks/:id/checklist
Add checklist item

**Request:**
```json
{
  "title": "Review existing documentation"
}
```

## PUT /tasks/:id/checklist/:itemId
Update checklist item

## POST /tasks/:id/checklist/:itemId/toggle
Toggle checklist item completion

## POST /tasks/:id/comments
Add comment

## POST /tasks/:id/attachments
Upload attachment

## GET /tasks/kanban
Get tasks in Kanban format

**Response:** `200 OK`
```json
{
  "success": true,
  "data": {
    "todo": [ ... ],
    "in_progress": [ ... ],
    "review": [ ... ],
    "done": [ ... ]
  }
}
```

---

# Operation/Change Management Endpoints

## GET /operations
List all operations

**Query Parameters:**
- `filter[status]=manager_review,scheduled`
- `filter[riskLevel]=high,critical`
- `filter[customerId]=uuid`
- `pendingApproval=true` (for current user)

**Response:** `200 OK`
```json
{
  "success": true,
  "data": [
    {
      "id": "uuid",
      "operationNumber": "OPS-202511-00001",
      "title": "Core Switch Replacement",
      "description": "...",
      "status": "manager_review",
      "riskLevel": "high",
      "customer": {
        "id": "uuid",
        "name": "Acme Corporation"
      },
      "assignedTo": {
        "id": "uuid",
        "fullName": "David Chen"
      },
      "scheduledStart": "2025-11-18T23:00:00Z",
      "scheduledEnd": "2025-11-19T02:00:00Z",
      "expectedOutageMinutes": 15,
      "affectedSystems": "Building A network",
      "approvals": {
        "teamLeader": "approved",
        "manager": "pending"
      },
      "createdAt": "2025-11-16T10:00:00Z"
    }
  ],
  "meta": { ... }
}
```

## GET /operations/:id
Get operation details (includes steps, approvals, attachments)

**Response:** `200 OK`
```json
{
  "success": true,
  "data": {
    "id": "uuid",
    "operationNumber": "OPS-202511-00001",
    "title": "...",
    "description": "...",
    "status": "manager_review",
    "riskLevel": "high",
    "customer": { ... },
    "project": { ... },
    "assignedTo": { ... },
    "createdBy": { ... },
    "scheduledStart": "...",
    "scheduledEnd": "...",
    "expectedOutageMinutes": 15,
    "affectedSystems": "...",
    "preChecks": "...",
    "rollbackPlan": "...",
    "validationSteps": "...",
    "steps": [
      {
        "id": "uuid",
        "stepNumber": 1,
        "title": "Backup configuration",
        "description": "...",
        "expectedResult": "...",
        "actualResult": null,
        "isCompleted": false,
        "durationMinutes": null
      }
    ],
    "approvals": [
      {
        "id": "uuid",
        "approverRole": "team_leader",
        "approver": {
          "id": "uuid",
          "fullName": "Mike Thompson"
        },
        "status": "approved",
        "comments": "Looks good, proceed",
        "approvedAt": "2025-11-16T14:00:00Z"
      },
      {
        "id": "uuid",
        "approverRole": "manager",
        "approver": {
          "id": "uuid",
          "fullName": "John Manager"
        },
        "status": "pending",
        "comments": null,
        "approvedAt": null
      }
    ],
    "attachments": [ ... ]
  }
}
```

## POST /operations
Create operation

**Request:**
```json
{
  "title": "Database Index Optimization",
  "description": "...",
  "customerId": "uuid",
  "projectId": "uuid",
  "riskLevel": "medium",
  "assignedTo": "uuid",
  "scheduledStart": "2025-11-20T02:00:00Z",
  "scheduledEnd": "2025-11-20T04:00:00Z",
  "expectedOutageMinutes": 5,
  "affectedSystems": "Production database",
  "preChecks": "1. Backup database\n2. Test on staging",
  "rollbackPlan": "Drop newly created indexes",
  "validationSteps": "1. Check query performance\n2. Monitor CPU usage"
}
```

## PUT /operations/:id
Update operation

## DELETE /operations/:id
Delete operation (only if in draft status)

## POST /operations/:id/submit
Submit operation for approval

## POST /operations/:id/approve
Approve operation (TL or Manager)

**Request:**
```json
{
  "comments": "Approved. Looks good to proceed."
}
```

## POST /operations/:id/reject
Reject operation

**Request:**
```json
{
  "comments": "Risk too high. Need more details on rollback."
}
```

## POST /operations/:id/start
Start operation execution

## POST /operations/:id/steps/:stepId/complete
Mark step as completed

**Request:**
```json
{
  "actualResult": "Configuration backed up successfully",
  "durationMinutes": 5
}
```

## POST /operations/:id/complete
Complete operation

**Request:**
```json
{
  "actualOutageMinutes": 8,
  "postOperationNotes": "Operation completed successfully",
  "lessonsLearned": "Pre-checks helped avoid issues"
}
```

## POST /operations/:id/rollback
Rollback operation

**Request:**
```json
{
  "reason": "Unexpected errors during execution",
  "notes": "..."
}
```

## POST /operations/:id/attachments
Upload MOP/SOP document

---

# Document Management Endpoints

## GET /documents
List all documents

**Query Parameters:**
- `filter[type]=hld,lld,sop`
- `filter[status]=approved`
- `filter[category]=Network`
- `filter[customerId]=uuid`
- `filter[projectId]=uuid`
- `search=firewall`

**Response:** `200 OK`
```json
{
  "success": true,
  "data": [
    {
      "id": "uuid",
      "title": "Network HLD - Acme Corp",
      "description": "...",
      "documentType": "hld",
      "status": "approved",
      "version": "2.0",
      "fileName": "acme_network_hld_v2.pdf",
      "fileSize": 2456789,
      "mimeType": "application/pdf",
      "uploadedBy": {
        "id": "uuid",
        "fullName": "David Chen"
      },
      "category": "Network Design",
      "tags": ["network", "hld", "acme"],
      "customer": {
        "id": "uuid",
        "name": "Acme Corporation"
      },
      "downloadCount": 45,
      "approvedBy": {
        "id": "uuid",
        "fullName": "John Manager"
      },
      "approvedAt": "2025-11-10T15:30:00Z",
      "createdAt": "2025-11-09T10:00:00Z"
    }
  ],
  "meta": { ... }
}
```

## GET /documents/:id
Get document details

## POST /documents
Upload document

**Request:** `multipart/form-data`
```
file: [file upload]
title: "Network HLD"
description: "..."
documentType: "hld"
category: "Network Design"
tags: ["network", "hld"]
customerId: "uuid"
projectId: "uuid"
```

## PUT /documents/:id
Update document metadata

## DELETE /documents/:id
Delete document

## GET /documents/:id/download
Download document file

## POST /documents/:id/approve
Approve document (TL/Manager)

## GET /documents/:id/versions
Get document version history

## POST /documents/:id/new-version
Upload new version

## POST /documents/search
Full-text search documents

**Request:**
```json
{
  "query": "firewall configuration",
  "type": ["sop", "manual"],
  "customerId": "uuid"
}
```

---

# Evaluation Endpoints

## GET /evaluations
List all evaluations

**Query Parameters:**
- `filter[userId]=uuid`
- `filter[period]=2025-10`
- `filter[status]=completed`

**Response:** `200 OK`
```json
{
  "success": true,
  "data": [
    {
      "id": "uuid",
      "user": {
        "id": "uuid",
        "fullName": "David Chen"
      },
      "evaluationPeriod": "2025-10",
      "evaluator": {
        "id": "uuid",
        "fullName": "John Manager"
      },
      "status": "completed",
      "finalScore": 93.5,
      "kpis": {
        "ticketsHandled": 45,
        "ticketsResolved": 43,
        "slaComplianceRate": 95.6,
        "tasksCompleted": 12,
        "operationsExecuted": 8,
        "customerSatisfactionAvg": 4.5
      },
      "completedAt": "2025-11-05T16:00:00Z"
    }
  ],
  "meta": { ... }
}
```

## GET /evaluations/:id
Get evaluation details

**Response:** `200 OK`
```json
{
  "success": true,
  "data": {
    "id": "uuid",
    "user": { ... },
    "evaluationPeriod": "2025-10",
    "evaluator": { ... },
    "status": "completed",
    "kpis": {
      "ticketsHandled": 45,
      "ticketsResolved": 43,
      "avgResolutionTimeHours": 18.5,
      "slaComplianceRate": 95.6,
      "tasksCompleted": 12,
      "operationsExecuted": 8,
      "documentsContributed": 5,
      "customerSatisfactionAvg": 4.5,
      "peerReviewScore": 4.3,
      "activityScore": 92.0
    },
    "scores": {
      "technicalSkills": 5,
      "communication": 5,
      "teamwork": 4,
      "initiative": 5,
      "reliability": 5
    },
    "selfEvaluationNotes": "...",
    "evaluatorNotes": "Excellent performance...",
    "strengths": "Strong technical skills, great team player",
    "areasForImprovement": "Could take on more leadership roles",
    "actionPlan": "Assign as mentor for junior engineers",
    "finalScore": 93.5,
    "completedAt": "2025-11-05T16:00:00Z"
  }
}
```

## POST /evaluations
Create evaluation

**Request:**
```json
{
  "userId": "uuid",
  "evaluationPeriod": "2025-11"
}
```

## PUT /evaluations/:id
Update evaluation

**Request:**
```json
{
  "technicalSkillsScore": 4,
  "communicationScore": 5,
  "teamworkScore": 4,
  "initiativeScore": 4,
  "reliabilityScore": 5,
  "evaluatorNotes": "Good performance this month",
  "strengths": "Strong problem-solving skills",
  "areasForImprovement": "Time management",
  "actionPlan": "Attend time management workshop"
}
```

## POST /evaluations/:id/submit
Submit evaluation (auto-calculate KPIs and final score)

## POST /evaluations/:id/complete
Complete evaluation (Manager final approval)

## GET /evaluations/my
Get current user's evaluations

## GET /evaluations/team
Get evaluations for team members (TL/Manager only)

---

# Activity & Audit Endpoints

## GET /activities
Get activity stream

**Query Parameters:**
- `filter[userId]=uuid`
- `filter[activityType]=ticket_created,ticket_updated`
- `filter[entityType]=ticket`
- `filter[entityId]=uuid`
- `startDate=2025-11-01`
- `endDate=2025-11-30`

**Response:** `200 OK`
```json
{
  "success": true,
  "data": [
    {
      "id": "uuid",
      "user": {
        "id": "uuid",
        "fullName": "David Chen",
        "avatarUrl": "..."
      },
      "activityType": "ticket_updated",
      "entityType": "ticket",
      "entityId": "uuid",
      "description": "Changed status from assigned to in_progress",
      "metadata": {
        "ticketNumber": "TKT-202511-00001",
        "oldStatus": "assigned",
        "newStatus": "in_progress"
      },
      "createdAt": "2025-11-17T13:30:00Z"
    }
  ],
  "meta": { ... }
}
```

## GET /activities/timeline/:userId
Get user activity timeline

## GET /activities/team
Get team activity feed

## GET /audit-logs
Get audit logs (Admin/Manager only)

**Response:** `200 OK`
```json
{
  "success": true,
  "data": [
    {
      "id": "uuid",
      "user": {
        "id": "uuid",
        "fullName": "John Manager"
      },
      "action": "UPDATE",
      "entityType": "user",
      "entityId": "uuid",
      "oldValues": {
        "role": "l1_engineer"
      },
      "newValues": {
        "role": "l2_engineer"
      },
      "ipAddress": "192.168.1.100",
      "createdAt": "2025-11-17T10:00:00Z"
    }
  ],
  "meta": { ... }
}
```

---

# Notification Endpoints

## GET /notifications
Get user notifications

**Query Parameters:**
- `filter[isRead]=false`
- `filter[type]=ticket_assigned,sla_breach_warning`

**Response:** `200 OK`
```json
{
  "success": true,
  "data": [
    {
      "id": "uuid",
      "type": "ticket_assigned",
      "title": "New Ticket Assigned",
      "message": "Ticket TKT-202511-00001 has been assigned to you",
      "entityType": "ticket",
      "entityId": "uuid",
      "isRead": false,
      "createdAt": "2025-11-17T12:00:00Z"
    }
  ],
  "meta": {
    "unreadCount": 5
  }
}
```

## GET /notifications/unread-count
Get unread notification count

## PUT /notifications/:id/read
Mark notification as read

## PUT /notifications/read-all
Mark all notifications as read

## DELETE /notifications/:id
Delete notification

---

# Reports & Analytics Endpoints

## GET /reports/dashboard
Get dashboard summary

**Response:** `200 OK`
```json
{
  "success": true,
  "data": {
    "tickets": {
      "total": 150,
      "open": 45,
      "critical": 5,
      "slaBreached": 3
    },
    "tasks": {
      "total": 78,
      "todo": 20,
      "inProgress": 15,
      "overdue": 3
    },
    "operations": {
      "pendingApproval": 4,
      "scheduled": 2,
      "completedThisMonth": 12
    },
    "team": {
      "totalEngineers": 8,
      "avgSlaCompliance": 94.5,
      "topPerformer": {
        "id": "uuid",
        "fullName": "David Chen",
        "score": 93.5
      }
    },
    "recentActivity": [ ... ]
  }
}
```

## GET /reports/tickets
Ticket reports with filters

**Query Parameters:**
- `startDate`, `endDate`
- `groupBy=status,severity,assignee,customer`
- `filter[customerId]=uuid`

**Response:** `200 OK`
```json
{
  "success": true,
  "data": {
    "summary": {
      "total": 150,
      "created": 45,
      "closed": 38,
      "avgResolutionTime": 19.5,
      "slaComplianceRate": 92.3
    },
    "byStatus": {
      "new": 5,
      "open": 10,
      "in_progress": 25,
      "resolved": 15,
      "closed": 95
    },
    "bySeverity": {
      "critical": 5,
      "high": 20,
      "medium": 80,
      "low": 45
    },
    "byAssignee": [
      {
        "assignee": "David Chen",
        "count": 45,
        "avgResolutionTime": 18.5
      }
    ],
    "trend": [
      {
        "date": "2025-11-01",
        "created": 5,
        "closed": 4
      }
    ]
  }
}
```

## GET /reports/tasks
Task reports

## GET /reports/operations
Operation reports

## GET /reports/team-performance
Team performance report

**Response:** `200 OK`
```json
{
  "success": true,
  "data": {
    "period": "2025-11",
    "members": [
      {
        "user": {
          "id": "uuid",
          "fullName": "David Chen"
        },
        "ticketsHandled": 45,
        "ticketsResolved": 43,
        "slaComplianceRate": 95.6,
        "tasksCompleted": 12,
        "avgResolutionTime": 18.5,
        "score": 93.5,
        "rank": 1
      }
    ],
    "teamAverage": {
      "slaComplianceRate": 92.3,
      "avgResolutionTime": 22.1,
      "customerSatisfaction": 4.3
    }
  }
}
```

## GET /reports/sla-compliance
SLA compliance report

## GET /reports/customer-satisfaction
Customer satisfaction report

## POST /reports/export
Export report to Excel/CSV/PDF

**Request:**
```json
{
  "reportType": "tickets",
  "format": "xlsx",
  "filters": {
    "startDate": "2025-11-01",
    "endDate": "2025-11-30",
    "customerId": "uuid"
  }
}
```

**Response:** File download

---

# WebSocket Events

## Connection
```javascript
const socket = io('http://localhost:5000', {
  auth: {
    token: 'your_access_token'
  }
});
```

## Events to Listen

### `notification`
New notification received
```json
{
  "type": "ticket_assigned",
  "title": "New Ticket Assigned",
  "message": "...",
  "data": { ... }
}
```

### `ticket:updated`
Ticket updated (for watchers)
```json
{
  "ticketId": "uuid",
  "ticketNumber": "TKT-202511-00001",
  "changes": {
    "status": "in_progress"
  }
}
```

### `ticket:comment`
New comment on watched ticket
```json
{
  "ticketId": "uuid",
  "comment": { ... }
}
```

### `operation:status`
Operation status changed
```json
{
  "operationId": "uuid",
  "operationNumber": "OPS-202511-00001",
  "status": "in_progress"
}
```

### `sla:warning`
SLA breach warning
```json
{
  "ticketId": "uuid",
  "ticketNumber": "TKT-202511-00001",
  "slaType": "resolution",
  "timeRemaining": 7200
}
```

## Events to Emit

### `join:ticket`
Join ticket room to receive updates
```javascript
socket.emit('join:ticket', { ticketId: 'uuid' });
```

### `leave:ticket`
Leave ticket room
```javascript
socket.emit('leave:ticket', { ticketId: 'uuid' });
```

---

# Error Codes

| Code | HTTP Status | Description |
|------|-------------|-------------|
| `UNAUTHORIZED` | 401 | Invalid or missing authentication token |
| `FORBIDDEN` | 403 | Insufficient permissions |
| `NOT_FOUND` | 404 | Resource not found |
| `VALIDATION_ERROR` | 400 | Request validation failed |
| `DUPLICATE_ENTRY` | 409 | Resource already exists |
| `SLA_BREACH` | 400 | Action would cause SLA breach |
| `INVALID_STATUS_TRANSITION` | 400 | Invalid status change |
| `APPROVAL_REQUIRED` | 403 | Action requires approval |
| `INTERNAL_ERROR` | 500 | Internal server error |

---

# Rate Limiting

- **Authentication endpoints**: 5 requests per minute per IP
- **General API**: 100 requests per minute per user
- **File uploads**: 10 uploads per minute per user
- **Reports/Export**: 20 requests per hour per user

Headers:
```
X-RateLimit-Limit: 100
X-RateLimit-Remaining: 95
X-RateLimit-Reset: 1700000000
```

---

**End of API Documentation**
