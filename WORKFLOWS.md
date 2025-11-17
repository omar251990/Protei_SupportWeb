# Protei_SupportWeb - Workflow Diagrams & Business Logic

## Overview
This document describes all business workflows, state transitions, approval processes, and business rules.

---

## 1. Ticket Workflow

### State Diagram
```
         ┌──────────┐
         │   NEW    │
         └────┬─────┘
              │
              ▼
         ┌──────────┐
         │   OPEN   │
         └────┬─────┘
              │
              ▼
         ┌──────────┐
         │ ASSIGNED │
         └────┬─────┘
              │
              ▼
         ┌──────────────┐
         │ IN PROGRESS  │
         └────┬─────────┘
              │
        ┌─────┴─────┐
        ▼           ▼
┌─────────────┐  ┌──────────────┐
│  PENDING    │  │   PENDING    │
│  CUSTOMER   │  │  INTERNAL    │
└──────┬──────┘  └──────┬───────┘
       │                │
       └────────┬───────┘
                ▼
         ┌──────────┐
         │ RESOLVED │
         └────┬─────┘
              │
              ▼
         ┌──────────┐
         │  CLOSED  │
         └──────────┘
```

### State Transitions & Permissions

| From State | To State | Action | Permission | Auto Actions |
|------------|----------|--------|------------|--------------|
| - | NEW | Create ticket | Any engineer | - Generate ticket number<br>- Set SLA deadlines<br>- Create activity log |
| NEW | OPEN | Acknowledge | TL, Engineer | - Log acknowledgment time |
| OPEN | ASSIGNED | Assign engineer | TL, Manager | - Set assigned_at timestamp<br>- Notify assignee<br>- Start response SLA if not started |
| ASSIGNED | IN_PROGRESS | Start work | Assigned engineer | - Set started_at timestamp<br>- Mark response SLA as met |
| IN_PROGRESS | PENDING_CUSTOMER | Wait for customer | Assigned engineer | - Pause SLA timer (optional)<br>- Notify customer contact |
| IN_PROGRESS | PENDING_INTERNAL | Wait for internal | Assigned engineer | - Log waiting reason<br>- Notify relevant team |
| PENDING_CUSTOMER | IN_PROGRESS | Customer responded | Any engineer | - Resume SLA timer<br>- Add activity log |
| PENDING_INTERNAL | IN_PROGRESS | Internal response | Any engineer | - Resume work<br>- Add activity log |
| IN_PROGRESS | RESOLVED | Issue fixed | Assigned engineer | - Set resolved_at timestamp<br>- Require resolution notes<br>- Check SLA compliance |
| RESOLVED | CLOSED | Close ticket | TL, Manager | - Set closed_at timestamp<br>- Lock ticket (read-only)<br>- Request customer satisfaction rating<br>- Update engineer stats |
| CLOSED | OPEN | Reopen | TL, Manager | - Reset resolved_at, closed_at<br>- Create reopen activity log<br>- Reset SLA timers |

### Business Rules

#### SLA Calculation
- **Response SLA**: Starts when ticket is created (status = NEW)
- **Resolution SLA**: Starts when ticket is created (status = NEW)
- **Pause SLA**: Optional when status = PENDING_CUSTOMER
- **Breach**: When current time > SLA deadline and ticket not resolved
- **Warning**: Send notification when 80% of SLA time elapsed

#### Auto-Assignment Logic (AI-Powered)
1. Get all L1/L2 engineers in relevant team
2. Calculate workload score for each:
   - Active tickets (weight: 3)
   - Tasks in progress (weight: 2)
   - SLA breached tickets (penalty: 5)
3. Check skill matching:
   - Tags from ticket vs engineer's handled tags
   - Customer familiarity
   - Similar tickets resolved by engineer
4. Rank engineers by: skill_match * (1 / workload_score)
5. Suggest top 3 engineers with reasons

#### Customer Satisfaction Collection
- Triggered when ticket closed
- Email sent to primary customer contact
- 1-5 star rating
- Optional feedback text
- Stored in ticket record
- Aggregated for engineer evaluation

---

## 2. Task Workflow

### State Diagram
```
   ┌────────┐
   │  TODO  │
   └───┬────┘
       │
       ▼
┌──────────────┐
│ IN PROGRESS  │
└──────┬───────┘
       │
       ▼
   ┌────────┐
   │ REVIEW │
   └───┬────┘
       │
       ▼
   ┌────────┐
   │  DONE  │
   └────────┘
```

### State Transitions

| From | To | Action | Permission | Auto Actions |
|------|-----|--------|------------|--------------|
| - | TODO | Create task | TL, Manager | - Generate task number<br>- Notify assignee |
| TODO | IN_PROGRESS | Start task | Assigned engineer | - Set started_at<br>- Start time tracking |
| IN_PROGRESS | REVIEW | Submit for review | Assigned engineer | - Notify TL<br>- Calculate actual hours |
| REVIEW | DONE | Approve | TL, Manager | - Set completed_at<br>- Update engineer stats |
| REVIEW | IN_PROGRESS | Request changes | TL, Manager | - Add review comments<br>- Notify engineer |
| IN_PROGRESS | TODO | Pause work | Assigned engineer | - Log pause reason |

### Business Rules

#### Subtask Completion
- Parent task cannot be marked DONE until all subtasks are completed
- Completion percentage = (completed subtasks / total subtasks) * 100

#### Time Tracking
- Automatic: Track time in IN_PROGRESS status
- Manual: Engineers can log time entries
- Total time = Sum of all time logs
- Variance = Actual hours - Estimated hours

---

## 3. Operation/Change Management Workflow

### State Diagram
```
    ┌─────────┐
    │  DRAFT  │
    └────┬────┘
         │
         ▼
    ┌──────────┐
    │SUBMITTED │
    └────┬─────┘
         │
         ▼
    ┌──────────┐
    │TL REVIEW │
    └────┬─────┘
         │
    ┌────┴─────┐
    ▼          ▼
┌─────────┐  ┌──────────┐
│TL REJECT│  │TL APPROVE│
└────┬────┘  └────┬─────┘
     │            │
     │            ▼
     │       ┌────────────────┐
     │       │ MANAGER REVIEW │
     │       └────┬───────────┘
     │            │
     │       ┌────┴─────────┐
     │       ▼              ▼
     │  ┌──────────┐  ┌─────────────┐
     │  │ MANAGER  │  │  MANAGER    │
     │  │ REJECT   │  │  APPROVED   │
     │  └────┬─────┘  └─────┬───────┘
     │       │               │
     └───────┴───────┐       ▼
                     │  ┌──────────┐
                     │  │SCHEDULED │
                     │  └────┬─────┘
                     │       │
                     │       ▼
                     │  ┌─────────────┐
                     │  │IN PROGRESS  │
                     │  └─────┬───────┘
                     │        │
                     │   ┌────┴────┐
                     │   ▼         ▼
                     │ ┌────────┐ ┌───────────┐
                     │ │COMPLETE│ │  FAILED   │
                     │ └────────┘ └─────┬─────┘
                     │                  │
                     │                  ▼
                     │            ┌────────────┐
                     │            │ ROLLED BACK│
                     │            └────────────┘
                     │
                     ▼
                ┌─────────┐
                │REJECTED │
                └─────────┘
```

### Approval Workflow

#### Two-Level Approval (Standard)
```
Engineer Creates → TL Approves → Manager Approves → Execution
```

#### Risk-Based Approval
- **Low Risk**: TL approval only
- **Medium Risk**: TL + Manager approval
- **High/Critical Risk**: TL + Manager + (Optional: Director approval)

### State Transitions & Permissions

| From | To | Action | Permission | Auto Actions |
|------|-----|--------|------------|--------------|
| - | DRAFT | Create operation | Any engineer | - Generate operation number<br>- Create approval records |
| DRAFT | SUBMITTED | Submit for approval | Creator | - Notify TL<br>- Set submission timestamp |
| SUBMITTED | TL_REVIEW | Auto-transition | System | - Update status |
| TL_REVIEW | TL_APPROVED | Approve as TL | Team Leader | - Log approval<br>- Notify Manager<br>- Create next approval |
| TL_REVIEW | REJECTED | Reject as TL | Team Leader | - Log rejection reason<br>- Notify creator |
| TL_APPROVED | MANAGER_REVIEW | Auto-transition | System | - Update status |
| MANAGER_REVIEW | MANAGER_APPROVED | Approve as Manager | Manager | - Log approval<br>- Notify creator<br>- Auto-schedule if time set |
| MANAGER_REVIEW | REJECTED | Reject as Manager | Manager | - Log rejection reason<br>- Notify creator & TL |
| MANAGER_APPROVED | SCHEDULED | Schedule operation | Creator, Manager | - Set scheduled time<br>- Send calendar invites<br>- Set reminder notifications |
| SCHEDULED | IN_PROGRESS | Start execution | Assigned engineer | - Set actual_start<br>- Enable step tracking |
| IN_PROGRESS | COMPLETED | Complete operation | Assigned engineer | - Require all steps completed<br>- Require post-op notes<br>- Set actual_end<br>- Calculate outage time<br>- Update stats |
| IN_PROGRESS | FAILED | Mark as failed | Assigned engineer | - Log failure reason<br>- Notify TL & Manager |
| FAILED | ROLLED_BACK | Execute rollback | Assigned engineer | - Log rollback steps<br>- Notify stakeholders |
| REJECTED | DRAFT | Revise operation | Creator | - Allow editing<br>- Clear previous rejections |

### Business Rules

#### Approval Requirements by Risk Level
```javascript
if (riskLevel === 'low') {
  requiredApprovals = ['team_leader'];
} else if (riskLevel === 'medium' || riskLevel === 'high') {
  requiredApprovals = ['team_leader', 'manager'];
} else if (riskLevel === 'critical') {
  requiredApprovals = ['team_leader', 'manager', 'director']; // Optional
}
```

#### Pre-Execution Checks
Before transitioning to IN_PROGRESS:
1. All approvals must be granted
2. Scheduled time must be within ±30 minutes of current time
3. All pre-checks must be acknowledged
4. Rollback plan must be documented

#### Step Execution Tracking
- Steps executed sequentially (can't skip)
- Each step requires:
  - Actual result
  - Duration
  - Completion confirmation
- If step fails:
  - Option to continue or rollback
  - Failure reason required

#### Post-Operation Actions
When operation COMPLETED:
1. Update engineer stats (operations_executed++)
2. Calculate actual vs expected outage
3. Send completion notification to customer
4. Archive operation
5. Create RCA document if issues occurred

---

## 4. Document Management Workflow

### State Diagram
```
   ┌─────────┐
   │  DRAFT  │
   └────┬────┘
        │
        ▼
   ┌─────────┐
   │ REVIEW  │
   └────┬────┘
        │
   ┌────┴─────┐
   ▼          ▼
┌──────────┐ ┌─────────┐
│APPROVED  │ │REJECTED │
└────┬─────┘ └────┬────┘
     │            │
     │            └──────┐
     ▼                   │
┌──────────┐            │
│ ACTIVE   │            │
└────┬─────┘            │
     │                  │
     ▼                  ▼
┌──────────┐       ┌─────────┐
│ARCHIVED  │       │ DRAFT   │
└──────────┘       └─────────┘
```

### Business Rules

#### Version Control
- New version upload creates new record in `document_versions`
- Current version updated in main `documents` table
- Old versions remain accessible
- Version format: MAJOR.MINOR (e.g., 2.1)
- Auto-increment minor version on update
- Major version manual

#### Access Control
- Public documents: Visible to all
- Private documents: Only assigned users/roles
- Customer documents: Only assigned customer's account manager + assigned users
- Project documents: Only project team members

#### Expiry & Review Dates
- **Expiry Date**: Document becomes "expired" (warning shown)
- **Review Date**: Notification sent to owner to review
- Automated email reminders 7 days before

---

## 5. Evaluation Workflow

### State Diagram
```
    ┌─────────┐
    │  DRAFT  │
    └────┬────┘
         │
         ▼
   ┌───────────┐
   │ SUBMITTED │
   └────┬──────┘
        │
        ▼
   ┌──────────┐
   │COMPLETED │
   └──────────┘
```

### Process Flow
```
Manager Creates Evaluation (for employee, for period)
    │
    ▼
System Auto-Populates KPIs (from tickets, tasks, operations data)
    │
    ▼
Manager Adds Scores & Comments
    │
    ▼
Manager Submits Evaluation
    │
    ▼
System Calculates Final Score (weighted average)
    │
    ▼
Employee Receives Notification
    │
    ▼
Employee Reviews & Adds Self-Evaluation Notes (optional)
    │
    ▼
Evaluation Marked as Completed
```

### KPI Auto-Calculation

#### Data Sources
```sql
-- For evaluation period 2025-11
SELECT
  COUNT(*) as tickets_handled
FROM tickets
WHERE assigned_to = :userId
  AND created_at >= '2025-11-01'
  AND created_at < '2025-12-01';

SELECT
  COUNT(*) as tickets_resolved
FROM tickets
WHERE assigned_to = :userId
  AND resolved_at >= '2025-11-01'
  AND resolved_at < '2025-12-01';

SELECT
  AVG(EXTRACT(EPOCH FROM (resolved_at - created_at)) / 3600) as avg_resolution_time_hours
FROM tickets
WHERE assigned_to = :userId
  AND resolved_at IS NOT NULL
  AND resolved_at >= '2025-11-01'
  AND resolved_at < '2025-12-01';

SELECT
  (COUNT(*) FILTER (WHERE resolved_at <= sla_resolution_due) * 100.0 / COUNT(*)) as sla_compliance_rate
FROM tickets
WHERE assigned_to = :userId
  AND resolved_at IS NOT NULL
  AND resolved_at >= '2025-11-01'
  AND resolved_at < '2025-12-01';

-- Similar queries for tasks, operations, documents, customer satisfaction
```

### Final Score Calculation

#### Weighted Average Formula
```javascript
const weights = {
  slaComplianceRate: 0.20,
  customerSatisfactionAvg: 0.15,
  avgResolutionTime: 0.10, // Lower is better, so invert
  ticketsResolved: 0.10,
  tasksCompleted: 0.05,
  operationsExecuted: 0.05,
  technicalSkills: 0.10,
  communication: 0.10,
  teamwork: 0.05,
  initiative: 0.05,
  reliability: 0.05
};

// Normalize each metric to 0-100 scale
const normalized = {
  slaComplianceRate: slaComplianceRate, // Already 0-100
  customerSatisfactionAvg: (customerSatisfactionAvg / 5) * 100,
  avgResolutionTime: Math.max(0, 100 - (avgResolutionTime / 24) * 100), // Invert: lower time = higher score
  ticketsResolved: (ticketsResolved / maxTicketsInTeam) * 100,
  tasksCompleted: (tasksCompleted / maxTasksInTeam) * 100,
  operationsExecuted: (operationsExecuted / maxOperationsInTeam) * 100,
  technicalSkills: (technicalSkills / 5) * 100,
  communication: (communication / 5) * 100,
  teamwork: (teamwork / 5) * 100,
  initiative: (initiative / 5) * 100,
  reliability: (reliability / 5) * 100
};

// Calculate weighted average
finalScore = Object.keys(weights).reduce((sum, key) => {
  return sum + (normalized[key] * weights[key]);
}, 0);
```

---

## 6. Notification Triggers

### Notification Matrix

| Event | Trigger | Recipients | Type | Template |
|-------|---------|------------|------|----------|
| Ticket Created | New ticket | Assigned TL | In-app, Email | "New ticket TKT-XXX created" |
| Ticket Assigned | Engineer assigned | Assigned engineer | In-app, Email, Push | "Ticket TKT-XXX assigned to you" |
| Ticket Comment | New comment | Ticket watchers, Assignee | In-app | "New comment on TKT-XXX" |
| Ticket @Mention | User mentioned | Mentioned user | In-app, Email | "You were mentioned in TKT-XXX" |
| SLA Warning (80%) | SLA 80% elapsed | Assignee, TL | In-app, Email | "SLA warning: TKT-XXX" |
| SLA Breach | SLA deadline passed | Assignee, TL, Manager | In-app, Email | "SLA breached: TKT-XXX" |
| Ticket Closed | Status = Closed | Customer, Creator | Email | "Ticket TKT-XXX resolved" |
| Task Assigned | Task assigned | Assigned engineer | In-app, Email | "Task TSK-XXX assigned to you" |
| Task Due Soon | Due date within 24h | Assigned engineer, TL | In-app, Email | "Task TSK-XXX due tomorrow" |
| Task Overdue | Due date passed | Assigned engineer, TL | In-app, Email | "Task TSK-XXX is overdue" |
| Operation Submitted | Status = Submitted | TL | In-app, Email | "Operation OPS-XXX requires your approval" |
| Operation Approved (TL) | TL approved | Manager | In-app, Email | "Operation OPS-XXX requires your approval" |
| Operation Approved (Mgr) | Manager approved | Creator, Assignee | In-app, Email | "Operation OPS-XXX approved" |
| Operation Rejected | Approval rejected | Creator | In-app, Email | "Operation OPS-XXX rejected" |
| Operation Scheduled | Scheduled time set | Assignee, TL, Customer | In-app, Email, Calendar | "Operation OPS-XXX scheduled for [date]" |
| Operation Reminder | 24h before scheduled | Assignee, TL | Email | "Reminder: Operation OPS-XXX tomorrow" |
| Operation Started | Status = In Progress | TL, Manager, Customer | In-app, Email | "Operation OPS-XXX started" |
| Operation Completed | Status = Completed | TL, Manager, Customer | In-app, Email | "Operation OPS-XXX completed" |
| Document Shared | User added to access | Shared user | In-app, Email | "Document [title] shared with you" |
| Evaluation Created | New evaluation | Evaluated user | In-app, Email | "Your evaluation for [period] is ready" |
| Evaluation Completed | Status = Completed | Evaluated user | In-app, Email | "Your evaluation for [period] is complete" |

### Notification Preferences
Users can configure:
- Email notifications ON/OFF per event type
- In-app notifications ON/OFF per event type
- Push notifications ON/OFF
- Digest mode (daily/weekly summary email)

---

## 7. Activity Logging Rules

### What to Log

Every user action that modifies data:
- CREATE: User creates entity
- UPDATE: User updates entity (log old & new values)
- DELETE: User deletes entity
- ASSIGN: User assigns ticket/task to another user
- STATUS_CHANGE: Status transitions
- COMMENT: User adds comment
- UPLOAD: User uploads file
- APPROVE: User approves operation
- REJECT: User rejects operation

### Activity Log Record
```json
{
  "id": "uuid",
  "userId": "uuid",
  "activityType": "ticket_updated",
  "entityType": "ticket",
  "entityId": "uuid",
  "description": "Changed status from in_progress to resolved",
  "metadata": {
    "ticketNumber": "TKT-202511-00001",
    "oldStatus": "in_progress",
    "newStatus": "resolved"
  },
  "ipAddress": "192.168.1.100",
  "userAgent": "Mozilla/5.0...",
  "createdAt": "2025-11-17T15:30:00Z"
}
```

### Audit Log (Immutable)
Critical changes logged to `audit_logs` table:
- User role changes
- Permission changes
- User deletion
- Customer deletion
- Document deletion
- System configuration changes

**Audit log records cannot be deleted** (regulatory compliance).

---

## 8. SLA Calculation Logic

### SLA Deadlines

#### Response SLA
- Starts: Ticket created
- Deadline: `created_at + customer.sla_response_time_hours`
- Met: When `responded_at` is set (first comment by engineer or status change to IN_PROGRESS)

#### Resolution SLA
- Starts: Ticket created
- Deadline: `created_at + customer.sla_resolution_time_hours`
- Met: When `resolved_at` is set (status = RESOLVED or CLOSED)

### SLA Status Calculation
```javascript
function calculateSlaStatus(ticket) {
  const now = new Date();
  const responseDue = ticket.slaResponseDue;
  const resolutionDue = ticket.slaResolutionDue;

  // Response SLA
  if (!ticket.respondedAt && now > responseDue) {
    return 'RESPONSE_BREACHED';
  }

  // Resolution SLA
  if (!ticket.resolvedAt && now > resolutionDue) {
    return 'RESOLUTION_BREACHED';
  }

  // Warning (80% threshold)
  const resolutionTimeElapsed = (now - ticket.createdAt) / (resolutionDue - ticket.createdAt);
  if (resolutionTimeElapsed > 0.8 && !ticket.resolvedAt) {
    return 'AT_RISK';
  }

  return 'ON_TRACK';
}
```

### Business Hours vs Calendar Hours
- **Calendar Hours** (default): Count all hours including nights/weekends
- **Business Hours** (optional): Count only M-F, 9am-5pm

---

## 9. Permission Checks

### Permission Check Logic
```javascript
function checkPermission(user, action, entity) {
  // Admin has all permissions
  if (user.role === 'admin') return true;

  // Check role-based permissions
  const permissionMatrix = {
    'tickets.create': ['admin', 'manager', 'team_leader', 'l2_engineer', 'l1_engineer'],
    'tickets.edit.own': ['admin', 'manager', 'team_leader', 'l2_engineer', 'l1_engineer'],
    'tickets.edit.all': ['admin', 'manager', 'team_leader'],
    'tickets.assign': ['admin', 'manager', 'team_leader'],
    'tickets.close': ['admin', 'manager', 'team_leader'],
    'operations.approve.tl': ['admin', 'manager', 'team_leader'],
    'operations.approve.manager': ['admin', 'manager'],
    // ... etc
  };

  const allowedRoles = permissionMatrix[action];
  if (!allowedRoles) return false;

  // Check if user's role is in allowed roles
  if (!allowedRoles.includes(user.role)) return false;

  // Additional ownership checks
  if (action === 'tickets.edit.own') {
    return entity.assignedTo === user.id || entity.createdBy === user.id;
  }

  return true;
}
```

---

## 10. Data Retention & Archival

### Soft Delete Policy
- All main entities use soft delete (deleted_at column)
- Soft-deleted records excluded from normal queries
- Admin can restore within 90 days
- Permanently deleted after 90 days (automated job)

### Archival Policy
- Closed tickets older than 1 year: Archive to separate table
- Completed operations older than 6 months: Archive
- Archived data: Read-only, accessible via Reports

---

**End of Workflows & Business Logic Documentation**
