# Protei_SupportWeb - UI/UX Design Documentation

## Design Philosophy

**Modern, Clean, Professional**
- Material Design 3 principles
- Consistent color palette
- Responsive design (mobile-first)
- Dark mode support
- Accessibility (WCAG 2.1 AA compliance)
- Micro-interactions and animations
- Creative, out-of-the-box UI elements

---

## Color Palette

### Primary Colors
- **Primary**: `#1976D2` (Blue)
- **Secondary**: `#DC004E` (Pink/Red)
- **Success**: `#4CAF50` (Green)
- **Warning**: `#FF9800` (Orange)
- **Error**: `#F44336` (Red)
- **Info**: `#2196F3` (Light Blue)

### Neutral Colors
- **Background**: `#F5F7FA` (Light mode), `#121212` (Dark mode)
- **Surface**: `#FFFFFF` (Light mode), `#1E1E1E` (Dark mode)
- **Text Primary**: `#212121` (Light mode), `#FFFFFF` (Dark mode)
- **Text Secondary**: `#757575` (Light mode), `#B0B0B0` (Dark mode)

### Status Colors
- **Critical**: `#D32F2F`
- **High**: `#F57C00`
- **Medium**: `#FBC02D`
- **Low**: `#388E3C`
- **New**: `#9C27B0`
- **In Progress**: `#2196F3`
- **Completed**: `#4CAF50`

---

## Typography

- **Font Family**: 'Inter', 'Roboto', -apple-system, sans-serif
- **Headings**:
  - H1: 32px, Bold, 40px line-height
  - H2: 28px, Semi-bold, 36px line-height
  - H3: 24px, Semi-bold, 32px line-height
  - H4: 20px, Medium, 28px line-height
  - H5: 18px, Medium, 24px line-height
- **Body**: 14px, Regular, 20px line-height
- **Small**: 12px, Regular, 18px line-height
- **Caption**: 11px, Regular, 16px line-height

---

## Layout Structure

```
┌─────────────────────────────────────────────────┐
│  Top Navigation Bar (64px height)              │
├────────┬────────────────────────────────────────┤
│        │                                        │
│ Sidebar│          Main Content Area            │
│ (280px)│                                        │
│        │                                        │
│        │                                        │
│        │                                        │
└────────┴────────────────────────────────────────┘
```

### Top Navigation Bar
- **Left**: Logo + Application name
- **Center**: Global search bar
- **Right**:
  - Notifications (badge counter)
  - User profile dropdown
  - Settings icon
  - Theme toggle (light/dark)

### Sidebar Navigation
- Collapsible (hover to expand)
- Active item highlighted
- Icons + labels
- Grouped by category
- Badge indicators for pending items

**Menu Structure**:
```
Dashboard
─────────
Tickets
  └─ My Tickets
  └─ All Tickets
  └─ New Ticket
Tasks
  └─ My Tasks
  └─ Team Tasks
  └─ Kanban Board
Operations
  └─ All Operations
  └─ Pending Approval
  └─ New Operation
─────────
Projects
Customers
Documents
─────────
Team Evaluation
Activity Timeline
Reports
─────────
Settings
Users (Admin)
Audit Logs (Admin)
```

---

## Page Designs

### 1. Login Page

**Layout**: Centered card on gradient background

**Elements**:
- Left: Illustration/graphic (40% width)
- Right: Login form (60% width)
  - Logo
  - Welcome message
  - Email input
  - Password input
  - "Remember me" checkbox
  - Login button (full width, primary color)
  - "Forgot password?" link
  - Footer: Copyright

**Features**:
- Animated gradient background
- Input validation with inline errors
- Loading state on button
- Password visibility toggle

---

### 2. Dashboard

**Layout**: Multi-widget grid layout

#### Top Stats Cards (4 columns)
```
┌─────────┬─────────┬─────────┬─────────┐
│ Open    │ Tasks   │ Pending │ SLA     │
│ Tickets │ Due     │ Ops     │ Status  │
│   45    │   12    │    4    │  92.5%  │
│ +5      │  -2     │   +1    │  +2.3%  │
└─────────┴─────────┴─────────┴─────────┘
```

**Card Design**:
- White background with subtle shadow
- Large number (32px)
- Label below
- Trend indicator (up/down arrow with percentage)
- Icon in top-right corner
- Color accent on left border based on status

#### Middle Section (2 columns, 60/40 split)

**Left Column**:
1. **Ticket Trend Chart** (Line chart)
   - Last 30 days
   - Created vs Resolved
   - Interactive tooltips
   - Legend
   - Height: 300px

2. **My Recent Tickets** (Table)
   - Ticket number
   - Title
   - Status badge
   - Priority
   - SLA countdown (with color coding)
   - Quick actions (View, Update)

**Right Column**:
1. **Pending Approvals** (List)
   - Operation number
   - Customer
   - Risk level badge
   - Scheduled time
   - Approve/Reject buttons

2. **Team Activity Feed** (Timeline)
   - User avatar
   - Action description
   - Time ago
   - Entity link
   - Scrollable (max height: 400px)

#### Bottom Section (3 columns)

1. **SLA Compliance Gauge** (Donut chart)
   - Percentage in center
   - Color gradient
   - Met/Breached legend

2. **Ticket Distribution** (Pie chart)
   - By severity
   - Interactive segments
   - Legend with counts

3. **Top Performers** (Leaderboard)
   - User avatar + name
   - Score/metric
   - Rank badge
   - Top 5 only

---

### 3. Tickets List Page

**Layout**: Full-width table with filters

#### Top Section
- **Page Title**: "Tickets"
- **Action Buttons**:
  - "+ New Ticket" (primary button, right)
  - "Export" dropdown (Excel, CSV, PDF)
  - "Filters" button (opens filter panel)
  - "Refresh" icon button

#### Filter Panel (Collapsible)
- **Status**: Multi-select chips (All, New, Open, In Progress, etc.)
- **Severity**: Toggle buttons (Critical, High, Medium, Low)
- **Priority**: Dropdown
- **Assigned To**: Autocomplete user search
- **Customer**: Autocomplete customer search
- **Project**: Autocomplete project search
- **SLA Status**: Toggle (At Risk, Breached, On Track)
- **Date Range**: Date picker (Created, Updated)
- **Tags**: Tag input
- **Apply** and **Reset** buttons

#### Tickets Table
**Features**:
- Sortable columns
- Sticky header
- Row hover effect
- Checkbox selection (bulk actions)
- Pagination (bottom)
- Rows per page selector (20, 50, 100)

**Columns**:
1. **Checkbox** (select)
2. **Ticket #** (link, blue)
3. **Title** (truncated, tooltip on hover)
4. **Status** (colored badge)
5. **Severity** (icon + text with color)
6. **Priority** (icon)
7. **Customer** (text)
8. **Assigned To** (avatar + name)
9. **SLA Status** (progress bar or countdown)
10. **Created** (relative time)
11. **Actions** (icon menu: View, Edit, Close)

**Row Colors**:
- Critical tickets: Light red background
- SLA breached: Light orange background
- Resolved: Light green background

**Empty State**:
- Illustration
- Message: "No tickets found"
- "Create New Ticket" button

---

### 4. Ticket Details Page (CREATIVE DESIGN)

**Layout**: Split view (Sidebar + Main content)

#### Left Sidebar (30% width)
**Ticket Information Card**:
- Ticket number (large, bold)
- Status dropdown (editable)
- Severity badges (editable)
- Priority (editable)
- Customer (link)
- Project (link, if exists)
- Assigned To (user selector)
- Created by + date
- Last updated + date

**SLA Card**:
- Response SLA: Progress bar with countdown
- Resolution SLA: Progress bar with countdown
- Color: Green (safe), Orange (warning), Red (breached)

**Actions Card**:
- "Close Ticket" button
- "Reassign" button
- "Add Watcher" button
- "Link Document" button
- "Clone Ticket" button

**Watchers List**:
- User avatars (stack)
- Hover to see names

**Tags**:
- Editable tag chips
- Add new tag input

**Ratings** (if closed):
- Difficulty (1-5 stars)
- Customer Satisfaction (1-5 stars)

#### Main Content Area (70% width)

**Tab Navigation**:
- Comments (default, badge count)
- Description
- Attachments (badge count)
- Time Logs
- Related Tickets
- History

##### Comments Tab (CHAT-STYLE UI) ★★★ CREATIVE ★★★

**Design**: Modern chat interface like Slack/Teams

```
┌──────────────────────────────────────────────────┐
│  [Avatar] John Doe              2 hours ago      │
│  ┌────────────────────────────────────────────┐  │
│  │ Initial report: Users cannot access...    │  │
│  │                                            │  │
│  │ [screenshot.png]                           │  │
│  └────────────────────────────────────────────┘  │
│                                                   │
│  [Avatar] Maria Garcia          1 hour ago       │
│  ┌────────────────────────────────────────────┐  │
│  │ Investigating now. Checked switch logs... │  │
│  │                                  [Internal]│  │
│  └────────────────────────────────────────────┘  │
│                                                   │
│  [Avatar] Maria Garcia          30 minutes ago   │
│  ┌────────────────────────────────────────────┐  │
│  │ ✓ Solution found! Replaced faulty cable.  │  │
│  │                             [Mark Solution]│  │
│  └────────────────────────────────────────────┘  │
└──────────────────────────────────────────────────┘

┌──────────────────────────────────────────────────┐
│  [@ mention] [📎 attach] [🔗 link]               │
│  ┌────────────────────────────────────────────┐  │
│  │  Type your comment here...                │  │
│  │                                            │  │
│  └────────────────────────────────────────────┘  │
│  [☑ Internal only]           [Send] [Cancel]    │
└──────────────────────────────────────────────────┘
```

**Features**:
- Bubble chat design
- User avatars
- Timestamp (relative)
- "Internal" badge (red, top-right)
- "Solution" badge (green checkmark)
- Reactions (emoji, like Slack)
- @mentions (autocomplete)
- Attachment preview inline
- "Mark as Solution" button
- Rich text editor (bold, italic, lists, code)
- File drag & drop
- Real-time updates (Socket.IO)

##### Description Tab
- Full description (rich text display)
- Edit button (if permitted)
- Customer contact info
- Affected systems
- Steps to reproduce

##### Attachments Tab
- Grid view of files
- File icons by type
- Download button
- Delete button
- Preview modal for images/PDFs
- Upload new file (drag & drop zone)

##### Time Logs Tab
- Table: User, Start Time, End Time, Duration, Description
- Total time spent (sum)
- "Log Time" button

##### Related Tickets Tab
- List of similar/related tickets
- AI suggestions (based on content similarity)
- Manual linking option

##### History Tab
- Timeline of all changes
- User, action, old value → new value
- Timestamp
- Audit trail

---

### 5. New Ticket Form

**Layout**: Stepper form (3 steps) OR Single page form

#### Single Page Design (Recommended)

**Left Side (60%)**:
- **Title** (text input, required)
- **Description** (rich text editor, required)
- **Customer** (autocomplete, required)
- **Project** (autocomplete, optional)
- **Severity** (toggle buttons with icons)
- **Type** (dropdown: Incident, Request, Problem, Change)
- **Priority** (dropdown)
- **Assign To** (user autocomplete with smart suggestions)
- **Tags** (tag input)
- **Attachments** (drag & drop zone)

**Right Side (40%)**:
- **Preview Card** (shows what ticket will look like)
- **Smart Suggestions** ★ CREATIVE ★:
  - Similar tickets detected
  - Suggested assignee (based on skills/workload)
  - Suggested documents
  - Estimated SLA

**Bottom**:
- "Create Ticket" (primary)
- "Create & Assign to Me" (secondary)
- "Save as Draft" (tertiary)
- "Cancel" (text button)

**Validation**:
- Inline validation
- Required field indicators
- Error messages below fields

---

### 6. Tasks - Kanban Board ★★★ CREATIVE ★★★

**Layout**: Horizontal columns with drag & drop

```
┌─────────────────────────────────────────────────────────────────────┐
│  Filters: [Assigned to me ▼] [Project ▼] [Due date ▼]   [+ Task]   │
├──────────┬──────────┬──────────┬──────────┬──────────────────────────┤
│ To Do    │In Progress│ Review  │   Done   │                          │
│   (15)   │    (8)   │   (4)   │   (23)   │                          │
├──────────┼──────────┼──────────┼──────────┤                          │
│ ┌──────┐ │ ┌──────┐ │ ┌──────┐ │ ┌──────┐ │                          │
│ │[Task]│ │ │[Task]│ │ │[Task]│ │ │[Task]│ │                          │
│ │      │ │ │      │ │ │      │ │ │      │ │                          │
│ │ TSK- │ │ │ TSK- │ │ │ TSK- │ │ │ TSK- │ │                          │
│ │ 00001│ │ │ 00002│ │ │ 00003│ │ │ 00004│ │                          │
│ │      │ │ │      │ │ │      │ │ │      │ │                          │
│ │[User]│ │ │[User]│ │ │[User]│ │ │[User]│ │                          │
│ │ Due  │ │ │ Due  │ │ │ Due  │ │ │ Done │ │                          │
│ └──────┘ │ └──────┘ │ └──────┘ │ └──────┘ │                          │
│          │          │          │          │                          │
│ ┌──────┐ │ ┌──────┐ │          │          │                          │
│ │[Task]│ │ │[Task]│ │          │          │                          │
│ └──────┘ │ └──────┘ │          │          │                          │
└──────────┴──────────┴──────────┴──────────┴──────────────────────────┘
```

**Task Card Design**:
- White card with shadow
- Task number (top-left, small)
- Title (truncated)
- Priority indicator (colored left border)
- Assignee avatar (bottom-left)
- Due date badge (bottom-right, colored if overdue)
- Checklist progress (e.g., "3/5 ✓")
- Tag chips
- Comment count icon
- Hover: Quick actions (Edit, Delete, View Details)

**Drag & Drop**:
- Visual feedback when dragging
- Drop zones highlighted
- Smooth animations
- Auto-status update on drop

**Features**:
- Filter by assignee, project, tags
- Search tasks
- Group by: Project, Assignee, Priority
- Quick add task (inline form at top of column)

---

### 7. Operations List Page

**Layout**: Timeline + Table hybrid

#### Pending Approvals Section (Top)
- Highlighted cards
- Operation number
- Title
- Risk level badge
- Scheduled time
- Quick approve/reject buttons
- Expandable to see details

#### Operations Timeline View ★ CREATIVE ★
- Vertical timeline
- Each operation as a card on the timeline
- Timeline shows scheduled dates
- Color coded by status:
  - Draft: Gray
  - Pending: Orange
  - Approved: Green
  - In Progress: Blue
  - Completed: Dark Green
  - Failed/Rolled Back: Red

**Card on Timeline**:
```
┌────────────────────────────────────────────────┐
│ OPS-202511-00001        [High Risk] [Scheduled]│
│ Core Switch Replacement                        │
│ Customer: Acme Corp                            │
│ Scheduled: Nov 18, 2025 11:00 PM - 2:00 AM    │
│ Assigned: David Chen                           │
│ Approvals: ✓ TL  ⏳ Manager                    │
│ [View Details] [Approve] [Reject]              │
└────────────────────────────────────────────────┘
```

#### Switch to Table View (Button)
- Standard table with filters
- Similar to tickets table

---

### 8. Operation Details Page ★★★ CREATIVE ★★★

**Layout**: Stepper UI + Real-time execution tracker

#### Top Section
- Operation number (large)
- Title
- Status badge (large, colored)
- Risk level
- Customer, Project
- Scheduled time
- Assigned engineer

#### Approval Flow (Visual Stepper)
```
┌─────────────────────────────────────────────────────┐
│  Submitted → TL Review → Manager Review → Approved  │
│     ✓           ✓            ⏳             ○       │
│  [Details]  [Details]     [Details]     [Details]   │
└─────────────────────────────────────────────────────┘
```

**Approval Details (Expandable)**:
- Approver name + role
- Status (Pending, Approved, Rejected)
- Comments
- Timestamp
- Action buttons (if pending for current user)

#### Tabs
1. **Overview**
   - Description
   - Affected systems
   - Expected outage
   - Pre-checks (checklist)
   - Rollback plan
   - Validation steps
   - Attachments

2. **Execution Steps** ★ CREATIVE ★
   **Real-time Tracker**:
   ```
   ┌──────────────────────────────────────────────┐
   │ Step 1: Backup configuration          ✓     │
   │ Duration: 5 min  Completed at 11:05 PM      │
   │ Result: Configuration backed up successfully│
   ├──────────────────────────────────────────────┤
   │ Step 2: Shutdown old switch           ▶     │
   │ Started at: 11:10 PM  [Timer: 00:02:34]    │
   │ [Mark Complete]                              │
   ├──────────────────────────────────────────────┤
   │ Step 3: Install new switch            ○     │
   │ Not started                                  │
   └──────────────────────────────────────────────┘
   ```

   **Features**:
   - Live timer for current step
   - Checkbox to mark complete
   - Input for actual result
   - Color coding (green=done, blue=active, gray=pending)
   - Overall progress bar at top

3. **Timeline**
   - All activities related to operation
   - Created, submitted, approved, executed, completed

4. **Documents**
   - MOP attachments
   - Related SOPs
   - Diagrams

---

### 9. Documents Library

**Layout**: Grid + List toggle

#### Top Section
- Search bar (full-text search)
- Filter panel (collapsible)
  - Document type
  - Category
  - Customer
  - Project
  - Status (Draft, Approved)
  - Date range
- View toggle (Grid / List)
- Upload button

#### Grid View ★ CREATIVE ★
- Document cards (3-4 per row)
- Large file type icon
- Document title
- Type badge
- Status badge
- Preview thumbnail (if image/PDF)
- Hover: Quick actions (Download, Share, Edit, Delete)
- Tags
- Upload date

**Card Design**:
```
┌──────────────────────────────────┐
│     📄 PDF Icon                  │
│                                  │
│  Network HLD - Acme Corp         │
│  [HLD] [Approved]                │
│  #network #design                │
│                                  │
│  Uploaded by: David Chen         │
│  Nov 10, 2025 • 2.4 MB          │
│  Downloads: 45                   │
└──────────────────────────────────┘
```

#### List View
- Table with columns:
  - Icon
  - Title
  - Type
  - Category
  - Status
  - Customer
  - Uploaded By
  - Date
  - Size
  - Downloads
  - Actions

#### Document Viewer Modal
- Full-screen modal
- PDF viewer / Image viewer
- Download button
- Print button
- Version history
- Share button (generate link, email)
- Access control settings

---

### 10. Team Evaluation Page ★★★ CREATIVE ★★★

**Layout**: Dashboard-style with KPI cards and charts

#### For Engineers (View Own Evaluation)

**Top Section**: Current Period Summary
- Large score card (center)
- Score: 93.5/100 (large, colored)
- Rank: #2 of 12
- Trend: ↑ +2.3 from last month

**KPI Grid** (3 columns):
```
┌─────────────┬─────────────┬─────────────┐
│ Tickets     │ SLA         │ Avg Res     │
│ Handled     │ Compliance  │ Time        │
│    45       │   95.6%     │  18.5 hrs   │
│    ↑ +5    │   ↑ +1.2%  │   ↓ -2.3   │
└─────────────┴─────────────┴─────────────┘

┌─────────────┬─────────────┬─────────────┐
│ Tasks       │ Operations  │ Customer    │
│ Completed   │ Executed    │ Satisfaction│
│    12       │      8      │    4.5/5    │
│    ↑ +3    │    = 0     │    ↑ +0.2  │
└─────────────┴─────────────┴─────────────┘
```

**Skills Radar Chart**:
- Technical Skills
- Communication
- Teamwork
- Initiative
- Reliability

**Trend Chart**:
- Last 6 months performance
- Line chart
- Score over time

**Evaluator Comments**:
- Card with manager's notes
- Strengths
- Areas for improvement
- Action plan

#### For Team Leaders/Managers

**Team Overview Dashboard**:

**Top Performers Leaderboard** (with avatars):
```
🏆 1. David Chen      93.5  ⭐⭐⭐⭐⭐
🥈 2. Maria Garcia   88.2  ⭐⭐⭐⭐
🥉 3. Robert Wilson  85.7  ⭐⭐⭐⭐
```

**Team Metrics Grid**:
- Average SLA Compliance
- Average Resolution Time
- Total Tickets Handled
- Customer Satisfaction

**Team Comparison Chart**:
- Bar chart comparing team members
- Multiple metrics selectable

**Pending Evaluations**:
- List of team members needing evaluation
- Quick action button

**Evaluation Form for Manager**:
- User selection dropdown
- Period selection
- Auto-populated KPIs (from system data)
- Manual scoring (1-5 stars):
  - Technical skills
  - Communication
  - Teamwork
  - Initiative
  - Reliability
- Text areas:
  - Evaluator notes
  - Strengths
  - Areas for improvement
  - Action plan
- Save draft / Submit

---

### 11. Activity Timeline Page ★ CREATIVE ★

**Layout**: Social media feed style

#### Filters (Top)
- User filter (dropdown, multi-select)
- Activity type filter (chips)
- Date range
- Entity type (Ticket, Task, Operation, etc.)

#### Timeline Feed
```
┌──────────────────────────────────────────────────┐
│ [Avatar] David Chen     2 hours ago              │
│ Updated ticket TKT-202511-00001                  │
│ Changed status: Assigned → In Progress           │
│ [View Ticket]                                    │
├──────────────────────────────────────────────────┤
│ [Avatar] Maria Garcia   3 hours ago              │
│ Commented on ticket TKT-202511-00002             │
│ "Investigated the issue. Found root cause..."    │
│ [View Comment]                                   │
├──────────────────────────────────────────────────┤
│ [Avatar] John Manager   5 hours ago              │
│ Approved operation OPS-202511-00001              │
│ [View Operation]                                 │
└──────────────────────────────────────────────────┘
```

**Features**:
- Infinite scroll
- Real-time updates (new activities appear at top)
- Clickable entity links
- User avatars
- Activity icons
- Relative timestamps
- Filter by "My Activity" / "Team Activity" / "All Activity"

---

### 12. Reports Page

**Layout**: Report builder + Saved reports

#### Tabs
1. **Dashboard** (pre-built reports)
2. **Tickets Report**
3. **Tasks Report**
4. **Operations Report**
5. **Team Performance**
6. **Custom Report** (advanced)

#### Report Builder Interface

**Left Panel (30%)**:
- Report type selector
- Date range picker
- Filters (dynamic based on report type)
- Grouping options
- Apply button

**Main Panel (70%)**:
- Charts/visualizations
- Data tables
- Summary statistics
- Export button (Excel, CSV, PDF)
- Save report button
- Schedule report button (email automation)

**Saved Reports**:
- List of saved reports
- Quick access
- Edit/Delete

---

### 13. Settings Page

**Layout**: Tabs

#### Tabs
1. **My Profile**
   - Avatar upload
   - Name, email, phone
   - Password change
   - Notification preferences
   - Time zone
   - Language

2. **Appearance**
   - Theme (Light/Dark/Auto)
   - Primary color picker
   - Font size
   - Sidebar preference (expanded/collapsed)

3. **Notifications**
   - Email notifications (checkboxes)
   - In-app notifications
   - Browser push notifications
   - Notification frequency

4. **System Settings** (Admin only)
   - SLA defaults
   - Email templates
   - Company info
   - Logo upload
   - Integrations

---

## Responsive Design

### Mobile (< 768px)
- Sidebar collapses to bottom navigation bar
- Stack widgets vertically
- Tables convert to card view
- Filters in drawer
- Floating action button for primary actions

### Tablet (768px - 1024px)
- Sidebar remains but condensed
- 2-column layouts become 1-column
- Smaller charts

### Desktop (> 1024px)
- Full layout as designed
- Multi-column grids
- Side-by-side panels

---

## Micro-Interactions & Animations

### Loading States
- Skeleton loaders (not spinners)
- Shimmer effect
- Progressive loading

### Transitions
- Smooth page transitions (200ms)
- Modal slide-in/fade
- Toast notifications (slide from top-right)
- Hover effects (scale 1.02, shadow increase)

### Success States
- Checkmark animation
- Confetti (for major milestones)
- Success toast

### Error States
- Shake animation on validation error
- Red border flash
- Error toast

---

## Accessibility Features

- Keyboard navigation (Tab, Arrow keys)
- Screen reader support
- ARIA labels
- High contrast mode
- Focus indicators
- Alt text for images
- Skip to content link

---

## Creative & Unique UI Elements

### 1. **Ticket SLA Countdown Widget**
- Circular progress ring
- Color changes as SLA approaches (green → yellow → orange → red)
- Pulse animation when critical

### 2. **Workload Distribution Heatmap**
- Calendar-style heatmap showing team workload
- Click cell to see details
- Color intensity = workload level

### 3. **Smart Assignment Suggestion**
- AI-powered suggestion card
- Shows recommended engineer with reason
- Confidence score
- Accept/Reject suggestion

### 4. **Operation Risk Meter**
- Visual risk gauge (speedometer style)
- Animated needle
- Color zones (green, yellow, red)

### 5. **Customer Satisfaction Mood Board**
- Emoji-based rating (😞 😐 🙂 😊 😁)
- Large, clickable
- Fun animations on click

### 6. **Activity Heatmap**
- GitHub-style contribution graph
- Shows daily activity intensity
- Hover to see details

### 7. **Team Productivity Score**
- Animated circular progress
- Changes color based on score
- Confetti animation on milestones

---

## Dark Mode Considerations

- All colors have dark mode equivalents
- Reduce white backgrounds to dark gray (#1E1E1E)
- Increase contrast for text
- Dim bright colors (reduce saturation)
- Use darker shadows

---

**End of UI/UX Design Documentation**
