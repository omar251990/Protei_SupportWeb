-- Protei_SupportWeb Database Schema
-- PostgreSQL 14+
-- Created: 2025-11-17

-- Enable UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Enable pgcrypto for encryption
CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- =====================================================
-- ENUMS
-- =====================================================

CREATE TYPE user_role AS ENUM ('admin', 'manager', 'team_leader', 'l2_engineer', 'l1_engineer', 'viewer');
CREATE TYPE user_status AS ENUM ('active', 'inactive', 'suspended');

CREATE TYPE ticket_status AS ENUM ('new', 'open', 'assigned', 'in_progress', 'pending_customer', 'pending_internal', 'resolved', 'closed');
CREATE TYPE ticket_severity AS ENUM ('critical', 'high', 'medium', 'low');
CREATE TYPE ticket_type AS ENUM ('incident', 'request', 'problem', 'change');
CREATE TYPE ticket_priority AS ENUM ('urgent', 'high', 'normal', 'low');

CREATE TYPE task_status AS ENUM ('todo', 'in_progress', 'review', 'done');
CREATE TYPE task_priority AS ENUM ('urgent', 'high', 'normal', 'low');

CREATE TYPE operation_status AS ENUM ('draft', 'submitted', 'tl_review', 'tl_approved', 'manager_review', 'manager_approved', 'rejected', 'scheduled', 'in_progress', 'completed', 'failed', 'rolled_back');
CREATE TYPE operation_risk AS ENUM ('low', 'medium', 'high', 'critical');

CREATE TYPE approval_status AS ENUM ('pending', 'approved', 'rejected');
CREATE TYPE approver_role AS ENUM ('team_leader', 'manager');

CREATE TYPE document_type AS ENUM ('hld', 'lld', 'sop', 'rca', 'manual', 'template', 'policy', 'diagram', 'other');
CREATE TYPE document_status AS ENUM ('draft', 'review', 'approved', 'archived');

CREATE TYPE project_status AS ENUM ('planning', 'active', 'on_hold', 'completed', 'cancelled');

CREATE TYPE activity_type AS ENUM (
  'user_login', 'user_logout',
  'ticket_created', 'ticket_updated', 'ticket_assigned', 'ticket_closed',
  'task_created', 'task_updated', 'task_completed',
  'operation_created', 'operation_submitted', 'operation_approved', 'operation_rejected', 'operation_executed',
  'document_uploaded', 'document_downloaded', 'document_updated',
  'comment_added', 'file_attached',
  'evaluation_created', 'evaluation_updated',
  'project_created', 'project_updated',
  'customer_created', 'customer_updated'
);

CREATE TYPE notification_type AS ENUM (
  'ticket_assigned', 'ticket_updated', 'ticket_comment',
  'task_assigned', 'task_due_soon',
  'operation_approval_required', 'operation_approved', 'operation_rejected', 'operation_scheduled',
  'sla_breach_warning',
  'evaluation_completed',
  'document_shared',
  'mention'
);

-- =====================================================
-- CORE TABLES
-- =====================================================

-- Users table
CREATE TABLE users (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  email VARCHAR(255) UNIQUE NOT NULL,
  password_hash VARCHAR(255) NOT NULL,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  role user_role NOT NULL DEFAULT 'l1_engineer',
  status user_status NOT NULL DEFAULT 'active',
  phone VARCHAR(50),
  avatar_url VARCHAR(500),
  department VARCHAR(100),
  job_title VARCHAR(100),
  team_leader_id UUID REFERENCES users(id) ON DELETE SET NULL,
  manager_id UUID REFERENCES users(id) ON DELETE SET NULL,
  email_verified BOOLEAN DEFAULT FALSE,
  last_login_at TIMESTAMP,
  password_reset_token VARCHAR(255),
  password_reset_expires TIMESTAMP,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  deleted_at TIMESTAMP
);

-- Refresh tokens for JWT
CREATE TABLE refresh_tokens (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  token VARCHAR(500) UNIQUE NOT NULL,
  expires_at TIMESTAMP NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  revoked_at TIMESTAMP
);

-- Customers table
CREATE TABLE customers (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  name VARCHAR(255) NOT NULL,
  code VARCHAR(50) UNIQUE NOT NULL,
  industry VARCHAR(100),
  website VARCHAR(255),
  address TEXT,
  city VARCHAR(100),
  country VARCHAR(100),
  sla_response_time_hours INTEGER DEFAULT 4,
  sla_resolution_time_hours INTEGER DEFAULT 24,
  account_manager_id UUID REFERENCES users(id) ON DELETE SET NULL,
  status VARCHAR(50) DEFAULT 'active',
  notes TEXT,
  created_by UUID REFERENCES users(id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  deleted_at TIMESTAMP
);

-- Customer contacts
CREATE TABLE customer_contacts (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  customer_id UUID NOT NULL REFERENCES customers(id) ON DELETE CASCADE,
  name VARCHAR(255) NOT NULL,
  email VARCHAR(255),
  phone VARCHAR(50),
  mobile VARCHAR(50),
  position VARCHAR(100),
  is_primary BOOLEAN DEFAULT FALSE,
  is_technical BOOLEAN DEFAULT FALSE,
  notes TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  deleted_at TIMESTAMP
);

-- Projects table
CREATE TABLE projects (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  customer_id UUID NOT NULL REFERENCES customers(id) ON DELETE CASCADE,
  name VARCHAR(255) NOT NULL,
  code VARCHAR(50) UNIQUE NOT NULL,
  description TEXT,
  status project_status NOT NULL DEFAULT 'planning',
  start_date DATE,
  end_date DATE,
  budget DECIMAL(15, 2),
  project_manager_id UUID REFERENCES users(id) ON DELETE SET NULL,
  team_leader_id UUID REFERENCES users(id) ON DELETE SET NULL,
  priority INTEGER DEFAULT 3,
  completion_percentage INTEGER DEFAULT 0,
  notes TEXT,
  created_by UUID REFERENCES users(id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  deleted_at TIMESTAMP
);

-- Project milestones
CREATE TABLE project_milestones (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  project_id UUID NOT NULL REFERENCES projects(id) ON DELETE CASCADE,
  title VARCHAR(255) NOT NULL,
  description TEXT,
  due_date DATE,
  completed_at TIMESTAMP,
  completed_by UUID REFERENCES users(id),
  sort_order INTEGER DEFAULT 0,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Project team members
CREATE TABLE project_team_members (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  project_id UUID NOT NULL REFERENCES projects(id) ON DELETE CASCADE,
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  role VARCHAR(100),
  added_by UUID REFERENCES users(id),
  added_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(project_id, user_id)
);

-- =====================================================
-- TICKETS
-- =====================================================

CREATE TABLE tickets (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  ticket_number VARCHAR(50) UNIQUE NOT NULL,
  title VARCHAR(500) NOT NULL,
  description TEXT,
  customer_id UUID NOT NULL REFERENCES customers(id) ON DELETE CASCADE,
  project_id UUID REFERENCES projects(id) ON DELETE SET NULL,
  status ticket_status NOT NULL DEFAULT 'new',
  severity ticket_severity NOT NULL DEFAULT 'medium',
  type ticket_type NOT NULL DEFAULT 'incident',
  priority ticket_priority NOT NULL DEFAULT 'normal',
  created_by UUID REFERENCES users(id) ON DELETE SET NULL,
  assigned_to UUID REFERENCES users(id) ON DELETE SET NULL,
  assigned_at TIMESTAMP,
  sla_response_due TIMESTAMP,
  sla_resolution_due TIMESTAMP,
  responded_at TIMESTAMP,
  resolved_at TIMESTAMP,
  closed_at TIMESTAMP,
  closed_by UUID REFERENCES users(id),
  difficulty_rating INTEGER CHECK (difficulty_rating BETWEEN 1 AND 5),
  customer_satisfaction_score INTEGER CHECK (customer_satisfaction_score BETWEEN 1 AND 5),
  tags TEXT[], -- Array of tags
  metadata JSONB DEFAULT '{}', -- Flexible metadata
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  deleted_at TIMESTAMP
);

-- Ticket comments (chat-style)
CREATE TABLE ticket_comments (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  ticket_id UUID NOT NULL REFERENCES tickets(id) ON DELETE CASCADE,
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE SET NULL,
  comment TEXT NOT NULL,
  is_internal BOOLEAN DEFAULT FALSE,
  is_solution BOOLEAN DEFAULT FALSE,
  parent_comment_id UUID REFERENCES ticket_comments(id) ON DELETE CASCADE,
  metadata JSONB DEFAULT '{}',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  deleted_at TIMESTAMP
);

-- Ticket attachments
CREATE TABLE ticket_attachments (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  ticket_id UUID NOT NULL REFERENCES tickets(id) ON DELETE CASCADE,
  uploaded_by UUID NOT NULL REFERENCES users(id) ON DELETE SET NULL,
  file_name VARCHAR(255) NOT NULL,
  file_path VARCHAR(500) NOT NULL,
  file_size INTEGER,
  mime_type VARCHAR(100),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Ticket watchers (users following a ticket)
CREATE TABLE ticket_watchers (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  ticket_id UUID NOT NULL REFERENCES tickets(id) ON DELETE CASCADE,
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  added_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(ticket_id, user_id)
);

-- Ticket time tracking
CREATE TABLE ticket_time_logs (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  ticket_id UUID NOT NULL REFERENCES tickets(id) ON DELETE CASCADE,
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  started_at TIMESTAMP NOT NULL,
  ended_at TIMESTAMP,
  duration_minutes INTEGER,
  description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- TASKS
-- =====================================================

CREATE TABLE tasks (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  task_number VARCHAR(50) UNIQUE NOT NULL,
  title VARCHAR(500) NOT NULL,
  description TEXT,
  status task_status NOT NULL DEFAULT 'todo',
  priority task_priority NOT NULL DEFAULT 'normal',
  created_by UUID REFERENCES users(id) ON DELETE SET NULL,
  assigned_to UUID REFERENCES users(id) ON DELETE SET NULL,
  assigned_at TIMESTAMP,
  project_id UUID REFERENCES projects(id) ON DELETE SET NULL,
  ticket_id UUID REFERENCES tickets(id) ON DELETE SET NULL,
  parent_task_id UUID REFERENCES tasks(id) ON DELETE CASCADE,
  due_date TIMESTAMP,
  started_at TIMESTAMP,
  completed_at TIMESTAMP,
  estimated_hours DECIMAL(5, 2),
  actual_hours DECIMAL(5, 2),
  tags TEXT[],
  sort_order INTEGER DEFAULT 0,
  metadata JSONB DEFAULT '{}',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  deleted_at TIMESTAMP
);

-- Task checklist items
CREATE TABLE task_checklist_items (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  task_id UUID NOT NULL REFERENCES tasks(id) ON DELETE CASCADE,
  title VARCHAR(255) NOT NULL,
  is_completed BOOLEAN DEFAULT FALSE,
  completed_at TIMESTAMP,
  completed_by UUID REFERENCES users(id),
  sort_order INTEGER DEFAULT 0,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Task comments
CREATE TABLE task_comments (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  task_id UUID NOT NULL REFERENCES tasks(id) ON DELETE CASCADE,
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE SET NULL,
  comment TEXT NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  deleted_at TIMESTAMP
);

-- Task attachments
CREATE TABLE task_attachments (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  task_id UUID NOT NULL REFERENCES tasks(id) ON DELETE CASCADE,
  uploaded_by UUID NOT NULL REFERENCES users(id) ON DELETE SET NULL,
  file_name VARCHAR(255) NOT NULL,
  file_path VARCHAR(500) NOT NULL,
  file_size INTEGER,
  mime_type VARCHAR(100),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- OPERATIONS / CHANGE MANAGEMENT
-- =====================================================

CREATE TABLE operations (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  operation_number VARCHAR(50) UNIQUE NOT NULL,
  title VARCHAR(500) NOT NULL,
  description TEXT,
  customer_id UUID NOT NULL REFERENCES customers(id) ON DELETE CASCADE,
  project_id UUID REFERENCES projects(id) ON DELETE SET NULL,
  status operation_status NOT NULL DEFAULT 'draft',
  risk_level operation_risk NOT NULL DEFAULT 'medium',
  created_by UUID REFERENCES users(id) ON DELETE SET NULL,
  assigned_to UUID REFERENCES users(id) ON DELETE SET NULL,
  affected_systems TEXT,
  scheduled_start TIMESTAMP,
  scheduled_end TIMESTAMP,
  expected_outage_minutes INTEGER,
  actual_start TIMESTAMP,
  actual_end TIMESTAMP,
  actual_outage_minutes INTEGER,
  pre_checks TEXT,
  rollback_plan TEXT,
  validation_steps TEXT,
  post_operation_notes TEXT,
  lessons_learned TEXT,
  tags TEXT[],
  metadata JSONB DEFAULT '{}',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  deleted_at TIMESTAMP
);

-- Operation execution steps
CREATE TABLE operation_steps (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  operation_id UUID NOT NULL REFERENCES operations(id) ON DELETE CASCADE,
  step_number INTEGER NOT NULL,
  title VARCHAR(255) NOT NULL,
  description TEXT,
  expected_result TEXT,
  actual_result TEXT,
  is_completed BOOLEAN DEFAULT FALSE,
  completed_at TIMESTAMP,
  completed_by UUID REFERENCES users(id),
  duration_minutes INTEGER,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Operation approvals
CREATE TABLE operation_approvals (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  operation_id UUID NOT NULL REFERENCES operations(id) ON DELETE CASCADE,
  approver_role approver_role NOT NULL,
  approver_id UUID REFERENCES users(id) ON DELETE SET NULL,
  status approval_status NOT NULL DEFAULT 'pending',
  comments TEXT,
  approved_at TIMESTAMP,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Operation attachments
CREATE TABLE operation_attachments (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  operation_id UUID NOT NULL REFERENCES operations(id) ON DELETE CASCADE,
  uploaded_by UUID NOT NULL REFERENCES users(id) ON DELETE SET NULL,
  file_name VARCHAR(255) NOT NULL,
  file_path VARCHAR(500) NOT NULL,
  file_size INTEGER,
  mime_type VARCHAR(100),
  document_type VARCHAR(50),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- DOCUMENTS
-- =====================================================

CREATE TABLE documents (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  title VARCHAR(500) NOT NULL,
  description TEXT,
  document_type document_type NOT NULL,
  status document_status NOT NULL DEFAULT 'draft',
  version VARCHAR(20) DEFAULT '1.0',
  file_name VARCHAR(255) NOT NULL,
  file_path VARCHAR(500) NOT NULL,
  file_size INTEGER,
  mime_type VARCHAR(100),
  uploaded_by UUID REFERENCES users(id) ON DELETE SET NULL,
  category VARCHAR(100),
  tags TEXT[],
  customer_id UUID REFERENCES customers(id) ON DELETE SET NULL,
  project_id UUID REFERENCES projects(id) ON DELETE SET NULL,
  expiry_date DATE,
  review_date DATE,
  approved_by UUID REFERENCES users(id),
  approved_at TIMESTAMP,
  download_count INTEGER DEFAULT 0,
  is_public BOOLEAN DEFAULT FALSE,
  metadata JSONB DEFAULT '{}',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  deleted_at TIMESTAMP
);

-- Document versions
CREATE TABLE document_versions (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  document_id UUID NOT NULL REFERENCES documents(id) ON DELETE CASCADE,
  version VARCHAR(20) NOT NULL,
  file_path VARCHAR(500) NOT NULL,
  file_size INTEGER,
  uploaded_by UUID REFERENCES users(id),
  change_notes TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Document access control
CREATE TABLE document_access (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  document_id UUID NOT NULL REFERENCES documents(id) ON DELETE CASCADE,
  user_id UUID REFERENCES users(id) ON DELETE CASCADE,
  role user_role,
  granted_by UUID REFERENCES users(id),
  granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(document_id, user_id)
);

-- Document links (polymorphic)
CREATE TABLE document_links (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  document_id UUID NOT NULL REFERENCES documents(id) ON DELETE CASCADE,
  entity_type VARCHAR(50) NOT NULL, -- 'ticket', 'task', 'operation', 'project'
  entity_id UUID NOT NULL,
  linked_by UUID REFERENCES users(id),
  linked_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- EVALUATIONS
-- =====================================================

CREATE TABLE evaluations (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  evaluation_period VARCHAR(20) NOT NULL, -- '2025-01', '2025-Q1'
  evaluator_id UUID REFERENCES users(id) ON DELETE SET NULL,
  status VARCHAR(50) DEFAULT 'draft', -- draft, submitted, completed
  -- KPI Scores
  tickets_handled INTEGER DEFAULT 0,
  tickets_resolved INTEGER DEFAULT 0,
  avg_resolution_time_hours DECIMAL(10, 2),
  sla_compliance_rate DECIMAL(5, 2),
  tasks_completed INTEGER DEFAULT 0,
  operations_executed INTEGER DEFAULT 0,
  documents_contributed INTEGER DEFAULT 0,
  customer_satisfaction_avg DECIMAL(3, 2),
  peer_review_score DECIMAL(3, 2),
  activity_score DECIMAL(5, 2),
  attendance_days INTEGER,
  -- Manager evaluation
  technical_skills_score INTEGER CHECK (technical_skills_score BETWEEN 1 AND 5),
  communication_score INTEGER CHECK (communication_score BETWEEN 1 AND 5),
  teamwork_score INTEGER CHECK (teamwork_score BETWEEN 1 AND 5),
  initiative_score INTEGER CHECK (initiative_score BETWEEN 1 AND 5),
  reliability_score INTEGER CHECK (reliability_score BETWEEN 1 AND 5),
  -- Comments
  self_evaluation_notes TEXT,
  evaluator_notes TEXT,
  strengths TEXT,
  areas_for_improvement TEXT,
  action_plan TEXT,
  -- Final score (weighted average)
  final_score DECIMAL(5, 2),
  -- Timestamps
  submitted_at TIMESTAMP,
  completed_at TIMESTAMP,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(user_id, evaluation_period)
);

-- =====================================================
-- ACTIVITY TRACKING
-- =====================================================

CREATE TABLE activities (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES users(id) ON DELETE SET NULL,
  activity_type activity_type NOT NULL,
  entity_type VARCHAR(50), -- 'ticket', 'task', 'operation', etc.
  entity_id UUID,
  description TEXT,
  metadata JSONB DEFAULT '{}',
  ip_address VARCHAR(45),
  user_agent TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Audit logs (immutable)
CREATE TABLE audit_logs (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES users(id) ON DELETE SET NULL,
  action VARCHAR(100) NOT NULL,
  entity_type VARCHAR(50) NOT NULL,
  entity_id UUID NOT NULL,
  old_values JSONB,
  new_values JSONB,
  ip_address VARCHAR(45),
  user_agent TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- NOTIFICATIONS
-- =====================================================

CREATE TABLE notifications (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  type notification_type NOT NULL,
  title VARCHAR(255) NOT NULL,
  message TEXT,
  entity_type VARCHAR(50),
  entity_id UUID,
  is_read BOOLEAN DEFAULT FALSE,
  read_at TIMESTAMP,
  metadata JSONB DEFAULT '{}',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- SETTINGS & CONFIGURATION
-- =====================================================

CREATE TABLE system_settings (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  key VARCHAR(100) UNIQUE NOT NULL,
  value TEXT,
  data_type VARCHAR(20) DEFAULT 'string', -- string, number, boolean, json
  description TEXT,
  is_public BOOLEAN DEFAULT FALSE,
  updated_by UUID REFERENCES users(id),
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- INDEXES
-- =====================================================

-- Users
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_role ON users(role);
CREATE INDEX idx_users_status ON users(status);
CREATE INDEX idx_users_team_leader ON users(team_leader_id);
CREATE INDEX idx_users_manager ON users(manager_id);
CREATE INDEX idx_users_deleted ON users(deleted_at);

-- Customers
CREATE INDEX idx_customers_code ON customers(code);
CREATE INDEX idx_customers_status ON customers(status);
CREATE INDEX idx_customers_deleted ON customers(deleted_at);

-- Projects
CREATE INDEX idx_projects_customer ON projects(customer_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_projects_code ON projects(code);
CREATE INDEX idx_projects_deleted ON projects(deleted_at);

-- Tickets
CREATE INDEX idx_tickets_number ON tickets(ticket_number);
CREATE INDEX idx_tickets_customer ON tickets(customer_id);
CREATE INDEX idx_tickets_project ON tickets(project_id);
CREATE INDEX idx_tickets_status ON tickets(status);
CREATE INDEX idx_tickets_severity ON tickets(severity);
CREATE INDEX idx_tickets_assigned_to ON tickets(assigned_to);
CREATE INDEX idx_tickets_created_by ON tickets(created_by);
CREATE INDEX idx_tickets_sla_response_due ON tickets(sla_response_due);
CREATE INDEX idx_tickets_sla_resolution_due ON tickets(sla_resolution_due);
CREATE INDEX idx_tickets_created_at ON tickets(created_at);
CREATE INDEX idx_tickets_deleted ON tickets(deleted_at);
CREATE INDEX idx_tickets_tags ON tickets USING GIN(tags);

-- Ticket comments
CREATE INDEX idx_ticket_comments_ticket ON ticket_comments(ticket_id);
CREATE INDEX idx_ticket_comments_user ON ticket_comments(user_id);
CREATE INDEX idx_ticket_comments_created ON ticket_comments(created_at);

-- Tasks
CREATE INDEX idx_tasks_number ON tasks(task_number);
CREATE INDEX idx_tasks_status ON tasks(status);
CREATE INDEX idx_tasks_assigned_to ON tasks(assigned_to);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_tasks_ticket ON tasks(ticket_id);
CREATE INDEX idx_tasks_due_date ON tasks(due_date);
CREATE INDEX idx_tasks_deleted ON tasks(deleted_at);

-- Operations
CREATE INDEX idx_operations_number ON operations(operation_number);
CREATE INDEX idx_operations_customer ON operations(customer_id);
CREATE INDEX idx_operations_status ON operations(status);
CREATE INDEX idx_operations_assigned_to ON operations(assigned_to);
CREATE INDEX idx_operations_scheduled_start ON operations(scheduled_start);
CREATE INDEX idx_operations_deleted ON operations(deleted_at);

-- Documents
CREATE INDEX idx_documents_type ON documents(document_type);
CREATE INDEX idx_documents_status ON documents(status);
CREATE INDEX idx_documents_customer ON documents(customer_id);
CREATE INDEX idx_documents_project ON documents(project_id);
CREATE INDEX idx_documents_category ON documents(category);
CREATE INDEX idx_documents_deleted ON documents(deleted_at);
CREATE INDEX idx_documents_tags ON documents USING GIN(tags);

-- Evaluations
CREATE INDEX idx_evaluations_user ON evaluations(user_id);
CREATE INDEX idx_evaluations_period ON evaluations(evaluation_period);
CREATE INDEX idx_evaluations_status ON evaluations(status);

-- Activities
CREATE INDEX idx_activities_user ON activities(user_id);
CREATE INDEX idx_activities_type ON activities(activity_type);
CREATE INDEX idx_activities_entity ON activities(entity_type, entity_id);
CREATE INDEX idx_activities_created ON activities(created_at);

-- Audit logs
CREATE INDEX idx_audit_logs_user ON audit_logs(user_id);
CREATE INDEX idx_audit_logs_entity ON audit_logs(entity_type, entity_id);
CREATE INDEX idx_audit_logs_created ON audit_logs(created_at);

-- Notifications
CREATE INDEX idx_notifications_user ON notifications(user_id);
CREATE INDEX idx_notifications_type ON notifications(type);
CREATE INDEX idx_notifications_read ON notifications(is_read);
CREATE INDEX idx_notifications_created ON notifications(created_at);

-- =====================================================
-- FULL-TEXT SEARCH INDEXES
-- =====================================================

-- Add tsvector columns for full-text search
ALTER TABLE tickets ADD COLUMN search_vector tsvector;
ALTER TABLE tasks ADD COLUMN search_vector tsvector;
ALTER TABLE documents ADD COLUMN search_vector tsvector;
ALTER TABLE operations ADD COLUMN search_vector tsvector;

-- Create triggers to auto-update search vectors
CREATE OR REPLACE FUNCTION tickets_search_trigger() RETURNS trigger AS $$
BEGIN
  NEW.search_vector :=
    setweight(to_tsvector('english', COALESCE(NEW.title, '')), 'A') ||
    setweight(to_tsvector('english', COALESCE(NEW.description, '')), 'B') ||
    setweight(to_tsvector('english', COALESCE(NEW.ticket_number, '')), 'A');
  RETURN NEW;
END
$$ LANGUAGE plpgsql;

CREATE TRIGGER tickets_search_update BEFORE INSERT OR UPDATE ON tickets
  FOR EACH ROW EXECUTE FUNCTION tickets_search_trigger();

CREATE INDEX idx_tickets_search ON tickets USING GIN(search_vector);

-- Similar triggers for other tables
CREATE OR REPLACE FUNCTION tasks_search_trigger() RETURNS trigger AS $$
BEGIN
  NEW.search_vector :=
    setweight(to_tsvector('english', COALESCE(NEW.title, '')), 'A') ||
    setweight(to_tsvector('english', COALESCE(NEW.description, '')), 'B');
  RETURN NEW;
END
$$ LANGUAGE plpgsql;

CREATE TRIGGER tasks_search_update BEFORE INSERT OR UPDATE ON tasks
  FOR EACH ROW EXECUTE FUNCTION tasks_search_trigger();

CREATE INDEX idx_tasks_search ON tasks USING GIN(search_vector);

CREATE OR REPLACE FUNCTION documents_search_trigger() RETURNS trigger AS $$
BEGIN
  NEW.search_vector :=
    setweight(to_tsvector('english', COALESCE(NEW.title, '')), 'A') ||
    setweight(to_tsvector('english', COALESCE(NEW.description, '')), 'B');
  RETURN NEW;
END
$$ LANGUAGE plpgsql;

CREATE TRIGGER documents_search_update BEFORE INSERT OR UPDATE ON documents
  FOR EACH ROW EXECUTE FUNCTION documents_search_trigger();

CREATE INDEX idx_documents_search ON documents USING GIN(search_vector);

-- =====================================================
-- FUNCTIONS
-- =====================================================

-- Function to generate unique ticket number
CREATE OR REPLACE FUNCTION generate_ticket_number() RETURNS VARCHAR AS $$
DECLARE
  new_number VARCHAR;
  year_month VARCHAR;
  seq INTEGER;
BEGIN
  year_month := TO_CHAR(CURRENT_DATE, 'YYYYMM');
  SELECT COALESCE(MAX(CAST(SUBSTRING(ticket_number FROM 10) AS INTEGER)), 0) + 1
  INTO seq
  FROM tickets
  WHERE ticket_number LIKE 'TKT-' || year_month || '-%';

  new_number := 'TKT-' || year_month || '-' || LPAD(seq::TEXT, 5, '0');
  RETURN new_number;
END;
$$ LANGUAGE plpgsql;

-- Function to generate unique task number
CREATE OR REPLACE FUNCTION generate_task_number() RETURNS VARCHAR AS $$
DECLARE
  new_number VARCHAR;
  year_month VARCHAR;
  seq INTEGER;
BEGIN
  year_month := TO_CHAR(CURRENT_DATE, 'YYYYMM');
  SELECT COALESCE(MAX(CAST(SUBSTRING(task_number FROM 10) AS INTEGER)), 0) + 1
  INTO seq
  FROM tasks
  WHERE task_number LIKE 'TSK-' || year_month || '-%';

  new_number := 'TSK-' || year_month || '-' || LPAD(seq::TEXT, 5, '0');
  RETURN new_number;
END;
$$ LANGUAGE plpgsql;

-- Function to generate unique operation number
CREATE OR REPLACE FUNCTION generate_operation_number() RETURNS VARCHAR AS $$
DECLARE
  new_number VARCHAR;
  year_month VARCHAR;
  seq INTEGER;
BEGIN
  year_month := TO_CHAR(CURRENT_DATE, 'YYYYMM');
  SELECT COALESCE(MAX(CAST(SUBSTRING(operation_number FROM 10) AS INTEGER)), 0) + 1
  INTO seq
  FROM operations
  WHERE operation_number LIKE 'OPS-' || year_month || '-%';

  new_number := 'OPS-' || year_month || '-' || LPAD(seq::TEXT, 5, '0');
  RETURN new_number;
END;
$$ LANGUAGE plpgsql;

-- =====================================================
-- TRIGGERS
-- =====================================================

-- Trigger to auto-update updated_at timestamp
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = CURRENT_TIMESTAMP;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Apply to all tables with updated_at
CREATE TRIGGER update_users_updated_at BEFORE UPDATE ON users
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_customers_updated_at BEFORE UPDATE ON customers
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_projects_updated_at BEFORE UPDATE ON projects
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_tickets_updated_at BEFORE UPDATE ON tickets
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_tasks_updated_at BEFORE UPDATE ON tasks
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_operations_updated_at BEFORE UPDATE ON operations
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_documents_updated_at BEFORE UPDATE ON documents
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_evaluations_updated_at BEFORE UPDATE ON evaluations
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- =====================================================
-- VIEWS
-- =====================================================

-- View for ticket statistics
CREATE VIEW ticket_stats AS
SELECT
  t.assigned_to,
  u.first_name || ' ' || u.last_name AS engineer_name,
  COUNT(*) AS total_tickets,
  COUNT(*) FILTER (WHERE t.status = 'closed') AS closed_tickets,
  COUNT(*) FILTER (WHERE t.status IN ('new', 'open', 'assigned', 'in_progress')) AS open_tickets,
  COUNT(*) FILTER (WHERE t.resolved_at <= t.sla_resolution_due OR t.sla_resolution_due IS NULL) AS sla_met,
  COUNT(*) FILTER (WHERE t.resolved_at > t.sla_resolution_due) AS sla_breached,
  AVG(EXTRACT(EPOCH FROM (t.resolved_at - t.created_at))/3600) AS avg_resolution_hours
FROM tickets t
LEFT JOIN users u ON t.assigned_to = u.id
WHERE t.deleted_at IS NULL
GROUP BY t.assigned_to, u.first_name, u.last_name;

-- View for operation approvals summary
CREATE VIEW operation_approval_summary AS
SELECT
  o.id,
  o.operation_number,
  o.title,
  o.status,
  MAX(CASE WHEN oa.approver_role = 'team_leader' THEN oa.status END) AS tl_approval_status,
  MAX(CASE WHEN oa.approver_role = 'manager' THEN oa.status END) AS manager_approval_status,
  MAX(CASE WHEN oa.approver_role = 'team_leader' THEN oa.approved_at END) AS tl_approved_at,
  MAX(CASE WHEN oa.approver_role = 'manager' THEN oa.approved_at END) AS manager_approved_at
FROM operations o
LEFT JOIN operation_approvals oa ON o.id = oa.operation_id
WHERE o.deleted_at IS NULL
GROUP BY o.id, o.operation_number, o.title, o.status;

-- =====================================================
-- DEFAULT DATA
-- =====================================================

-- Insert default system settings
INSERT INTO system_settings (key, value, data_type, description, is_public) VALUES
  ('site_name', 'Protei SupportWeb', 'string', 'Application name', true),
  ('default_sla_response_hours', '4', 'number', 'Default SLA response time in hours', false),
  ('default_sla_resolution_hours', '24', 'number', 'Default SLA resolution time in hours', false),
  ('ticket_auto_assign', 'false', 'boolean', 'Enable automatic ticket assignment', false),
  ('max_file_upload_mb', '50', 'number', 'Maximum file upload size in MB', false),
  ('email_notifications_enabled', 'true', 'boolean', 'Enable email notifications', false),
  ('session_timeout_minutes', '60', 'number', 'Session timeout in minutes', false);

-- =====================================================
-- COMMENTS
-- =====================================================

COMMENT ON TABLE users IS 'System users with role-based access';
COMMENT ON TABLE customers IS 'Customer organizations';
COMMENT ON TABLE tickets IS 'Support tickets with SLA tracking';
COMMENT ON TABLE tasks IS 'Internal tasks for team members';
COMMENT ON TABLE operations IS 'Change management operations with approval workflow';
COMMENT ON TABLE documents IS 'Document repository with version control';
COMMENT ON TABLE evaluations IS 'Team member performance evaluations';
COMMENT ON TABLE activities IS 'User activity tracking for audit';
COMMENT ON TABLE audit_logs IS 'Immutable audit trail';
COMMENT ON TABLE notifications IS 'In-app notifications';

-- End of schema
