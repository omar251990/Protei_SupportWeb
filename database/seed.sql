-- Protei_SupportWeb Seed Data
-- Sample data for development and testing

-- =====================================================
-- USERS
-- =====================================================
-- Password for all users: Password123!
-- Hashed with bcrypt (10 rounds)

INSERT INTO users (id, email, password_hash, first_name, last_name, role, status, phone, department, job_title) VALUES
  -- Admin
  ('00000000-0000-0000-0000-000000000001', 'admin@protei.com', '$2b$10$EIXvPH8v7YFvWqvWfV8tYOuGzD8nK0yMxKGDXEKQJvkHqrQGkMWuS', 'System', 'Administrator', 'admin', 'active', '+1-555-0001', 'IT', 'System Administrator'),

  -- Managers
  ('00000000-0000-0000-0000-000000000002', 'john.manager@protei.com', '$2b$10$EIXvPH8v7YFvWqvWfV8tYOuGzD8nK0yMxKGDXEKQJvkHqrQGkMWuS', 'John', 'Manager', 'manager', 'active', '+1-555-0002', 'Support', 'Support Manager'),
  ('00000000-0000-0000-0000-000000000003', 'sarah.director@protei.com', '$2b$10$EIXvPH8v7YFvWqvWfV8tYOuGzD8nK0yMxKGDXEKQJvkHqrQGkMWuS', 'Sarah', 'Director', 'manager', 'active', '+1-555-0003', 'Support', 'Technical Director'),

  -- Team Leaders
  ('00000000-0000-0000-0000-000000000004', 'mike.tl@protei.com', '$2b$10$EIXvPH8v7YFvWqvWfV8tYOuGzD8nK0yMxKGDXEKQJvkHqrQGkMWuS', 'Mike', 'Thompson', 'team_leader', 'active', '+1-555-0004', 'Support', 'Team Leader - Networks'),
  ('00000000-0000-0000-0000-000000000005', 'lisa.tl@protei.com', '$2b$10$EIXvPH8v7YFvWqvWfV8tYOuGzD8nK0yMxKGDXEKQJvkHqrQGkMWuS', 'Lisa', 'Anderson', 'team_leader', 'active', '+1-555-0005', 'Support', 'Team Leader - Systems'),

  -- L2 Engineers
  ('00000000-0000-0000-0000-000000000006', 'david.eng@protei.com', '$2b$10$EIXvPH8v7YFvWqvWfV8tYOuGzD8nK0yMxKGDXEKQJvkHqrQGkMWuS', 'David', 'Chen', 'l2_engineer', 'active', '+1-555-0006', 'Support', 'Senior Support Engineer'),
  ('00000000-0000-0000-0000-000000000007', 'maria.eng@protei.com', '$2b$10$EIXvPH8v7YFvWqvWfV8tYOuGzD8nK0yMxKGDXEKQJvkHqrQGkMWuS', 'Maria', 'Garcia', 'l2_engineer', 'active', '+1-555-0007', 'Support', 'Network Engineer'),
  ('00000000-0000-0000-0000-000000000008', 'robert.eng@protei.com', '$2b$10$EIXvPH8v7YFvWqvWfV8tYOuGzD8nK0yMxKGDXEKQJvkHqrQGkMWuS', 'Robert', 'Wilson', 'l2_engineer', 'active', '+1-555-0008', 'Support', 'Systems Engineer'),

  -- L1 Engineers
  ('00000000-0000-0000-0000-000000000009', 'emily.l1@protei.com', '$2b$10$EIXvPH8v7YFvWqvWfV8tYOuGzD8nK0yMxKGDXEKQJvkHqrQGkMWuS', 'Emily', 'Brown', 'l1_engineer', 'active', '+1-555-0009', 'Support', 'Support Engineer'),
  ('00000000-0000-0000-0000-000000000010', 'james.l1@protei.com', '$2b$10$EIXvPH8v7YFvWqvWfV8tYOuGzD8nK0yMxKGDXEKQJvkHqrQGkMWuS', 'James', 'Taylor', 'l1_engineer', 'active', '+1-555-0010', 'Support', 'NOC Engineer'),
  ('00000000-0000-0000-0000-000000000011', 'anna.l1@protei.com', '$2b$10$EIXvPH8v7YFvWqvWfV8tYOuGzD8nK0yMxKGDXEKQJvkHqrQGkMWuS', 'Anna', 'Martinez', 'l1_engineer', 'active', '+1-555-0011', 'Support', 'Support Engineer'),

  -- Viewer
  ('00000000-0000-0000-0000-000000000012', 'viewer@protei.com', '$2b$10$EIXvPH8v7YFvWqvWfV8tYOuGzD8nK0yMxKGDXEKQJvkHqrQGkMWuS', 'Read', 'Only', 'viewer', 'active', '+1-555-0012', 'Management', 'Viewer');

-- Update hierarchy relationships
UPDATE users SET team_leader_id = '00000000-0000-0000-0000-000000000004', manager_id = '00000000-0000-0000-0000-000000000002' WHERE id IN ('00000000-0000-0000-0000-000000000006', '00000000-0000-0000-0000-000000000007', '00000000-0000-0000-0000-000000000009', '00000000-0000-0000-0000-000000000010');
UPDATE users SET team_leader_id = '00000000-0000-0000-0000-000000000005', manager_id = '00000000-0000-0000-0000-000000000002' WHERE id IN ('00000000-0000-0000-0000-000000000008', '00000000-0000-0000-0000-000000000011');
UPDATE users SET manager_id = '00000000-0000-0000-0000-000000000002' WHERE id IN ('00000000-0000-0000-0000-000000000004', '00000000-0000-0000-0000-000000000005');

-- =====================================================
-- CUSTOMERS
-- =====================================================

INSERT INTO customers (id, name, code, industry, website, city, country, sla_response_time_hours, sla_resolution_time_hours, account_manager_id, created_by) VALUES
  ('10000000-0000-0000-0000-000000000001', 'Acme Corporation', 'ACME', 'Technology', 'https://acme.com', 'New York', 'USA', 2, 8, '00000000-0000-0000-0000-000000000002', '00000000-0000-0000-0000-000000000001'),
  ('10000000-0000-0000-0000-000000000002', 'TechGlobal Inc', 'TECHGL', 'Telecommunications', 'https://techglobal.com', 'London', 'UK', 4, 24, '00000000-0000-0000-0000-000000000002', '00000000-0000-0000-0000-000000000001'),
  ('10000000-0000-0000-0000-000000000003', 'DataFlow Systems', 'DATAFL', 'IT Services', 'https://dataflow.com', 'Singapore', 'Singapore', 1, 4, '00000000-0000-0000-0000-000000000003', '00000000-0000-0000-0000-000000000001'),
  ('10000000-0000-0000-0000-000000000004', 'MegaBank Financial', 'MEGABNK', 'Finance', 'https://megabank.com', 'Frankfurt', 'Germany', 1, 2, '00000000-0000-0000-0000-000000000002', '00000000-0000-0000-0000-000000000001'),
  ('10000000-0000-0000-0000-000000000005', 'CloudNet Solutions', 'CLOUDNT', 'Cloud Services', 'https://cloudnet.com', 'San Francisco', 'USA', 4, 24, '00000000-0000-0000-0000-000000000003', '00000000-0000-0000-0000-000000000001');

-- Customer contacts
INSERT INTO customer_contacts (customer_id, name, email, phone, position, is_primary, is_technical) VALUES
  ('10000000-0000-0000-0000-000000000001', 'Tom Anderson', 'tom.anderson@acme.com', '+1-212-555-1001', 'IT Director', true, true),
  ('10000000-0000-0000-0000-000000000001', 'Jane Smith', 'jane.smith@acme.com', '+1-212-555-1002', 'Network Manager', false, true),
  ('10000000-0000-0000-0000-000000000002', 'Peter Brown', 'peter.brown@techglobal.com', '+44-20-7946-0958', 'CTO', true, true),
  ('10000000-0000-0000-0000-000000000003', 'Wei Zhang', 'wei.zhang@dataflow.com', '+65-6123-4567', 'Operations Manager', true, true),
  ('10000000-0000-0000-0000-000000000004', 'Hans Mueller', 'hans.mueller@megabank.com', '+49-69-1234-5678', 'Head of IT', true, true),
  ('10000000-0000-0000-0000-000000000005', 'Rachel Green', 'rachel.green@cloudnet.com', '+1-415-555-9000', 'VP Engineering', true, true);

-- =====================================================
-- PROJECTS
-- =====================================================

INSERT INTO projects (id, customer_id, name, code, description, status, start_date, end_date, project_manager_id, team_leader_id, completion_percentage, created_by) VALUES
  ('20000000-0000-0000-0000-000000000001', '10000000-0000-0000-0000-000000000001', 'Network Infrastructure Upgrade', 'ACME-NET-2025', 'Upgrade core network infrastructure to support 100G connectivity', 'active', '2025-01-15', '2025-06-30', '00000000-0000-0000-0000-000000000002', '00000000-0000-0000-0000-000000000004', 45, '00000000-0000-0000-0000-000000000002'),
  ('20000000-0000-0000-0000-000000000002', '10000000-0000-0000-0000-000000000002', 'Cloud Migration Phase 1', 'TECHGL-CLOUD-01', 'Migrate on-premise applications to AWS cloud', 'active', '2025-02-01', '2025-12-31', '00000000-0000-0000-0000-000000000003', '00000000-0000-0000-0000-000000000005', 30, '00000000-0000-0000-0000-000000000003'),
  ('20000000-0000-0000-0000-000000000003', '10000000-0000-0000-0000-000000000004', 'Security Hardening Project', 'MEGABNK-SEC-2025', 'Implement advanced security measures and compliance', 'active', '2025-03-01', '2025-09-30', '00000000-0000-0000-0000-000000000002', '00000000-0000-0000-0000-000000000004', 20, '00000000-0000-0000-0000-000000000002'),
  ('20000000-0000-0000-0000-000000000004', '10000000-0000-0000-0000-000000000005', 'Multi-Region Deployment', 'CLOUDNT-MR-2025', 'Deploy services across multiple AWS regions', 'planning', '2025-04-01', '2025-10-31', '00000000-0000-0000-0000-000000000003', '00000000-0000-0000-0000-000000000005', 10, '00000000-0000-0000-0000-000000000003');

-- Project team members
INSERT INTO project_team_members (project_id, user_id, role, added_by) VALUES
  ('20000000-0000-0000-0000-000000000001', '00000000-0000-0000-0000-000000000004', 'Team Leader', '00000000-0000-0000-0000-000000000002'),
  ('20000000-0000-0000-0000-000000000001', '00000000-0000-0000-0000-000000000006', 'Lead Engineer', '00000000-0000-0000-0000-000000000002'),
  ('20000000-0000-0000-0000-000000000001', '00000000-0000-0000-0000-000000000007', 'Network Engineer', '00000000-0000-0000-0000-000000000002'),
  ('20000000-0000-0000-0000-000000000002', '00000000-0000-0000-0000-000000000005', 'Team Leader', '00000000-0000-0000-0000-000000000003'),
  ('20000000-0000-0000-0000-000000000002', '00000000-0000-0000-0000-000000000008', 'Systems Engineer', '00000000-0000-0000-0000-000000000003');

-- Project milestones
INSERT INTO project_milestones (project_id, title, description, due_date, sort_order) VALUES
  ('20000000-0000-0000-0000-000000000001', 'Site Survey Completed', 'Complete physical site survey and assessment', '2025-02-15', 1),
  ('20000000-0000-0000-0000-000000000001', 'Equipment Procurement', 'Order and receive all network equipment', '2025-03-30', 2),
  ('20000000-0000-0000-0000-000000000001', 'Installation Phase 1', 'Install equipment at primary data center', '2025-05-15', 3),
  ('20000000-0000-0000-0000-000000000001', 'Testing and Validation', 'Complete testing and performance validation', '2025-06-15', 4);

-- =====================================================
-- TICKETS
-- =====================================================

INSERT INTO tickets (id, ticket_number, title, description, customer_id, project_id, status, severity, type, priority, created_by, assigned_to, assigned_at, sla_response_due, sla_resolution_due, tags) VALUES
  ('30000000-0000-0000-0000-000000000001', 'TKT-202511-00001', 'Network connectivity issue in Building A', 'Users in Building A cannot access internal resources. Intermittent connectivity observed.', '10000000-0000-0000-0000-000000000001', '20000000-0000-0000-0000-000000000001', 'in_progress', 'high', 'incident', 'urgent', '00000000-0000-0000-0000-000000000009', '00000000-0000-0000-0000-000000000007', NOW() - INTERVAL '2 hours', NOW() + INTERVAL '2 hours', NOW() + INTERVAL '6 hours', ARRAY['network', 'connectivity', 'building-a']),
  ('30000000-0000-0000-0000-000000000002', 'TKT-202511-00002', 'Request for additional VPN accounts', 'Customer requests 10 new VPN accounts for remote workers', '10000000-0000-0000-0000-000000000001', NULL, 'assigned', 'low', 'request', 'normal', '00000000-0000-0000-0000-000000000004', '00000000-0000-0000-0000-000000000009', NOW() - INTERVAL '1 day', NOW() + INTERVAL '3 hours', NOW() + INTERVAL '23 hours', ARRAY['vpn', 'access', 'request']),
  ('30000000-0000-0000-0000-000000000003', 'TKT-202511-00003', 'Cloud instance performance degradation', 'EC2 instances showing high CPU usage and slow response times', '10000000-0000-0000-0000-000000000002', '20000000-0000-0000-0000-000000000002', 'pending_customer', 'medium', 'problem', 'high', '00000000-0000-0000-0000-000000000010', '00000000-0000-0000-0000-000000000008', NOW() - INTERVAL '6 hours', NOW() - INTERVAL '2 hours', NOW() + INTERVAL '18 hours', ARRAY['cloud', 'performance', 'aws']),
  ('30000000-0000-0000-0000-000000000004', 'TKT-202511-00004', 'Firewall rule change required', 'Need to open port 8443 for new application deployment', '10000000-0000-0000-0000-000000000004', '20000000-0000-0000-0000-000000000003', 'resolved', 'low', 'change', 'normal', '00000000-0000-0000-0000-000000000006', '00000000-0000-0000-0000-000000000006', NOW() - INTERVAL '2 days', NOW() - INTERVAL '46 hours', NOW() - INTERVAL '22 hours', ARRAY['firewall', 'security', 'change']),
  ('30000000-0000-0000-0000-000000000005', 'TKT-202511-00005', 'Database backup failure', 'Automated database backup job failed last night', '10000000-0000-0000-0000-000000000003', NULL, 'open', 'critical', 'incident', 'urgent', '00000000-0000-0000-0000-000000000011', '00000000-0000-0000-0000-000000000008', NOW() - INTERVAL '8 hours', NOW() - INTERVAL '7 hours', NOW() - INTERVAL '4 hours', ARRAY['database', 'backup', 'critical']);

UPDATE tickets SET resolved_at = NOW() - INTERVAL '1 day' WHERE id = '30000000-0000-0000-0000-000000000004';
UPDATE tickets SET responded_at = NOW() - INTERVAL '1 hour' WHERE assigned_to IS NOT NULL;

-- Ticket comments
INSERT INTO ticket_comments (ticket_id, user_id, comment, is_internal) VALUES
  ('30000000-0000-0000-0000-000000000001', '00000000-0000-0000-0000-000000000007', 'Investigated the issue. Found that switch in Building A has high error rates on port 24.', true),
  ('30000000-0000-0000-0000-000000000001', '00000000-0000-0000-0000-000000000007', 'Scheduled maintenance window tonight at 11 PM to replace the faulty switch.', false),
  ('30000000-0000-0000-0000-000000000003', '00000000-0000-0000-0000-000000000008', 'Checked CloudWatch metrics. CPU spikes correlate with database queries. Possible query optimization needed.', true),
  ('30000000-0000-0000-0000-000000000003', '00000000-0000-0000-0000-000000000008', 'Waiting for customer to provide database query logs for analysis.', false),
  ('30000000-0000-0000-0000-000000000004', '00000000-0000-0000-0000-000000000006', 'Firewall rule added successfully. Change number CHG-2025-1156. Validated connectivity.', false);

-- =====================================================
-- TASKS
-- =====================================================

INSERT INTO tasks (id, task_number, title, description, status, priority, created_by, assigned_to, assigned_at, project_id, due_date, estimated_hours) VALUES
  ('40000000-0000-0000-0000-000000000001', 'TSK-202511-00001', 'Create network topology documentation', 'Document current network topology for Building A-D', 'in_progress', 'high', '00000000-0000-0000-0000-000000000004', '00000000-0000-0000-0000-000000000007', NOW() - INTERVAL '2 days', '20000000-0000-0000-0000-000000000001', NOW() + INTERVAL '3 days', 8.0),
  ('40000000-0000-0000-0000-000000000002', 'TSK-202511-00002', 'Review and update SOP for VPN provisioning', 'Update VPN provisioning SOP with new Cisco AnyConnect procedures', 'todo', 'normal', '00000000-0000-0000-0000-000000000004', '00000000-0000-0000-0000-000000000009', NOW() - INTERVAL '1 day', NULL, NOW() + INTERVAL '7 days', 4.0),
  ('40000000-0000-0000-0000-000000000003', 'TSK-202511-00003', 'Conduct security audit for MegaBank', 'Perform comprehensive security audit of all systems', 'review', 'urgent', '00000000-0000-0000-0000-000000000002', '00000000-0000-0000-0000-000000000006', NOW() - INTERVAL '5 days', '20000000-0000-0000-0000-000000000003', NOW() + INTERVAL '2 days', 40.0),
  ('40000000-0000-0000-0000-000000000004', 'TSK-202511-00004', 'Prepare cloud migration runbook', 'Create detailed runbook for Phase 1 cloud migration', 'in_progress', 'high', '00000000-0000-0000-0000-000000000005', '00000000-0000-0000-0000-000000000008', NOW() - INTERVAL '3 days', '20000000-0000-0000-0000-000000000002', NOW() + INTERVAL '5 days', 16.0),
  ('40000000-0000-0000-0000-000000000005', 'TSK-202511-00005', 'Monthly team meeting preparation', 'Prepare slides and agenda for monthly team meeting', 'done', 'normal', '00000000-0000-0000-0000-000000000004', '00000000-0000-0000-0000-000000000004', NOW() - INTERVAL '7 days', NULL, NOW() - INTERVAL '1 day', 2.0);

UPDATE tasks SET started_at = NOW() - INTERVAL '2 days' WHERE status = 'in_progress';
UPDATE tasks SET completed_at = NOW() - INTERVAL '1 day', actual_hours = 2.5 WHERE status = 'done';

-- Task checklist items
INSERT INTO task_checklist_items (task_id, title, is_completed, sort_order) VALUES
  ('40000000-0000-0000-0000-000000000001', 'Map Building A network', true, 1),
  ('40000000-0000-0000-0000-000000000001', 'Map Building B network', true, 2),
  ('40000000-0000-0000-0000-000000000001', 'Map Building C network', false, 3),
  ('40000000-0000-0000-0000-000000000001', 'Map Building D network', false, 4),
  ('40000000-0000-0000-0000-000000000001', 'Create Visio diagrams', false, 5);

-- =====================================================
-- OPERATIONS
-- =====================================================

INSERT INTO operations (id, operation_number, title, description, customer_id, project_id, status, risk_level, created_by, assigned_to, scheduled_start, scheduled_end, expected_outage_minutes, affected_systems, pre_checks, rollback_plan) VALUES
  ('50000000-0000-0000-0000-000000000001', 'OPS-202511-00001', 'Core Switch Replacement - Building A', 'Replace faulty core switch in Building A data closet', '10000000-0000-0000-0000-000000000001', '20000000-0000-0000-0000-000000000001', 'manager_review', 'high', '00000000-0000-0000-0000-000000000007', '00000000-0000-0000-0000-000000000007', '2025-11-18 23:00:00', '2025-11-19 02:00:00', 15, 'Building A network, 150 users affected', '1. Verify backup switch is operational\n2. Confirm all cables are labeled\n3. Download current switch config', 'Revert to old switch if new switch fails POST'),
  ('50000000-0000-0000-0000-000000000002', 'OPS-202511-00002', 'Database Index Optimization', 'Add indexes to improve query performance on production database', '10000000-0000-0000-0000-000000000002', '20000000-0000-0000-0000-000000000002', 'tl_review', 'medium', '00000000-0000-0000-0000-000000000008', '00000000-0000-0000-0000-000000000008', '2025-11-20 02:00:00', '2025-11-20 04:00:00', 5, 'Production PostgreSQL database', '1. Backup database\n2. Test indexes on staging\n3. Estimate creation time', 'Drop newly created indexes'),
  ('50000000-0000-0000-0000-000000000003', 'OPS-202511-00003', 'Firewall Firmware Upgrade', 'Upgrade firewall firmware to patch security vulnerabilities', '10000000-0000-0000-0000-000000000004', '20000000-0000-0000-0000-000000000003', 'completed', 'critical', '00000000-0000-0000-0000-000000000006', '00000000-0000-0000-0000-000000000006', '2025-11-15 22:00:00', '2025-11-15 23:30:00', 10, 'Perimeter firewall, all internet traffic', '1. Download firmware v8.2.1\n2. Verify MD5 checksum\n3. Backup configuration', 'Reboot to previous firmware version');

UPDATE operations SET actual_start = '2025-11-15 22:05:00', actual_end = '2025-11-15 23:20:00', actual_outage_minutes = 8, post_operation_notes = 'Upgrade completed successfully. No issues encountered.' WHERE id = '50000000-0000-0000-0000-000000000003';

-- Operation approvals
INSERT INTO operation_approvals (operation_id, approver_role, approver_id, status, comments, approved_at) VALUES
  ('50000000-0000-0000-0000-000000000001', 'team_leader', '00000000-0000-0000-0000-000000000004', 'approved', 'Approved. Please proceed with manager approval.', NOW() - INTERVAL '2 hours'),
  ('50000000-0000-0000-0000-000000000001', 'manager', '00000000-0000-0000-0000-000000000002', 'pending', NULL, NULL),
  ('50000000-0000-0000-0000-000000000002', 'team_leader', '00000000-0000-0000-0000-000000000005', 'pending', NULL, NULL),
  ('50000000-0000-0000-0000-000000000003', 'team_leader', '00000000-0000-0000-0000-000000000004', 'approved', 'Low risk operation. Approved.', '2025-11-14 10:00:00'),
  ('50000000-0000-0000-0000-000000000003', 'manager', '00000000-0000-0000-0000-000000000002', 'approved', 'Critical security update. Proceed as planned.', '2025-11-14 14:00:00');

-- Operation steps
INSERT INTO operation_steps (operation_id, step_number, title, description, expected_result, is_completed, completed_at) VALUES
  ('50000000-0000-0000-0000-000000000003', 1, 'Upload firmware to firewall', 'Upload firmware file v8.2.1 to firewall flash memory', 'Firmware file uploaded, MD5 verified', true, '2025-11-15 22:10:00'),
  ('50000000-0000-0000-0000-000000000003', 2, 'Install firmware', 'Install firmware and reboot firewall', 'Firewall rebooted with new firmware', true, '2025-11-15 22:25:00'),
  ('50000000-0000-0000-0000-000000000003', 3, 'Verify firewall status', 'Check firewall status, interfaces, and routes', 'All interfaces up, routing table correct', true, '2025-11-15 22:35:00'),
  ('50000000-0000-0000-0000-000000000003', 4, 'Test internet connectivity', 'Test internet access from internal network', 'Internet access working from all VLANs', true, '2025-11-15 22:45:00'),
  ('50000000-0000-0000-0000-000000000003', 5, 'Monitor for 30 minutes', 'Monitor firewall logs and performance', 'No errors, performance normal', true, '2025-11-15 23:15:00');

-- =====================================================
-- DOCUMENTS
-- =====================================================

INSERT INTO documents (id, title, description, document_type, status, file_name, file_path, file_size, mime_type, uploaded_by, category, tags, customer_id, project_id, approved_by, approved_at) VALUES
  ('60000000-0000-0000-0000-000000000001', 'Network HLD - Acme Corp', 'High-level design for Acme Corporation network infrastructure', 'hld', 'approved', 'acme_network_hld_v2.pdf', '/uploads/documents/acme_network_hld_v2.pdf', 2456789, 'application/pdf', '00000000-0000-0000-0000-000000000006', 'Network Design', ARRAY['network', 'hld', 'acme'], '10000000-0000-0000-0000-000000000001', '20000000-0000-0000-0000-000000000001', '00000000-0000-0000-0000-000000000002', '2025-11-10 15:30:00'),
  ('60000000-0000-0000-0000-000000000002', 'VPN Configuration SOP', 'Standard operating procedure for VPN account provisioning', 'sop', 'approved', 'vpn_provisioning_sop_v3.pdf', '/uploads/documents/vpn_provisioning_sop_v3.pdf', 567234, 'application/pdf', '00000000-0000-0000-0000-000000000009', 'Access Management', ARRAY['vpn', 'sop', 'security'], NULL, NULL, '00000000-0000-0000-0000-000000000004', '2025-11-05 09:00:00'),
  ('60000000-0000-0000-0000-000000000003', 'Firewall Upgrade RCA', 'Root cause analysis for firewall firmware upgrade', 'rca', 'approved', 'firewall_upgrade_rca_nov2025.pdf', '/uploads/documents/firewall_upgrade_rca_nov2025.pdf', 345123, 'application/pdf', '00000000-0000-0000-0000-000000000006', 'Security', ARRAY['firewall', 'rca', 'security'], '10000000-0000-0000-0000-000000000004', '20000000-0000-0000-0000-000000000003', '00000000-0000-0000-0000-000000000002', '2025-11-16 10:00:00'),
  ('60000000-0000-0000-0000-000000000004', 'AWS Cloud Migration LLD', 'Low-level design for AWS cloud migration project', 'lld', 'review', 'aws_migration_lld_v1.pdf', '/uploads/documents/aws_migration_lld_v1.pdf', 3456789, 'application/pdf', '00000000-0000-0000-0000-000000000008', 'Cloud', ARRAY['aws', 'lld', 'migration'], '10000000-0000-0000-0000-000000000002', '20000000-0000-0000-0000-000000000002', NULL, NULL),
  ('60000000-0000-0000-0000-000000000005', 'Cisco Switch Manual', 'Configuration manual for Cisco Catalyst 9300 switches', 'manual', 'approved', 'cisco_9300_manual.pdf', '/uploads/documents/cisco_9300_manual.pdf', 8901234, 'application/pdf', '00000000-0000-0000-0000-0000-0000004', 'Hardware', ARRAY['cisco', 'manual', 'switch'], NULL, NULL, '00000000-0000-0000-0000-000000000004', '2025-10-01 12:00:00');

-- =====================================================
-- EVALUATIONS
-- =====================================================

INSERT INTO evaluations (id, user_id, evaluation_period, evaluator_id, status, tickets_handled, tickets_resolved, avg_resolution_time_hours, sla_compliance_rate, tasks_completed, operations_executed, documents_contributed, customer_satisfaction_avg, technical_skills_score, communication_score, teamwork_score, initiative_score, reliability_score, evaluator_notes, final_score, completed_at) VALUES
  ('70000000-0000-0000-0000-000000000001', '00000000-0000-0000-0000-000000000006', '2025-10', '00000000-0000-0000-0000-000000000002', 'completed', 45, 43, 18.5, 95.6, 12, 8, 5, 4.5, 5, 5, 4, 5, 5, 'Excellent performance. Consistently delivers high-quality work. Strong technical skills and great team player.', 93.5, '2025-11-05 16:00:00'),
  ('70000000-0000-0000-0000-000000000002', '00000000-0000-0000-0000-000000000007', '2025-10', '00000000-0000-0000-0000-000000000002', 'completed', 38, 36, 22.3, 94.7, 10, 6, 3, 4.3, 4, 4, 5, 4, 5, 'Good performance. Strong network expertise. Very reliable.', 88.2, '2025-11-05 16:30:00'),
  ('70000000-0000-0000-0000-000000000003', '00000000-0000-0000-0000-000000000009', '2025-10', '00000000-0000-0000-0000-000000000004', 'completed', 52, 48, 16.2, 92.3, 8, 2, 1, 4.1, 3, 4, 4, 3, 4, 'Solid performance. Handles high ticket volume efficiently. Could improve technical depth.', 82.5, '2025-11-06 10:00:00');

-- =====================================================
-- ACTIVITIES (Sample)
-- =====================================================

INSERT INTO activities (user_id, activity_type, entity_type, entity_id, description, ip_address) VALUES
  ('00000000-0000-0000-0000-000000000007', 'ticket_updated', 'ticket', '30000000-0000-0000-0000-000000000001', 'Changed status from assigned to in_progress', '192.168.1.105'),
  ('00000000-0000-0000-0000-000000000007', 'comment_added', 'ticket', '30000000-0000-0000-0000-000000000001', 'Added comment: Investigated the issue...', '192.168.1.105'),
  ('00000000-0000-0000-0000-000000000006', 'operation_created', 'operation', '50000000-0000-0000-0000-000000000003', 'Created operation OPS-202511-00003', '192.168.1.102'),
  ('00000000-0000-0000-0000-000000000004', 'operation_approved', 'operation', '50000000-0000-0000-0000-000000000003', 'Approved operation as Team Leader', '192.168.1.110'),
  ('00000000-0000-0000-0000-000000000002', 'operation_approved', 'operation', '50000000-0000-0000-0000-000000000003', 'Approved operation as Manager', '192.168.1.100');

-- =====================================================
-- NOTIFICATIONS (Sample)
-- =====================================================

INSERT INTO notifications (user_id, type, title, message, entity_type, entity_id, is_read) VALUES
  ('00000000-0000-0000-0000-000000000007', 'ticket_assigned', 'New Ticket Assigned', 'Ticket TKT-202511-00001 has been assigned to you', 'ticket', '30000000-0000-0000-0000-000000000001', true),
  ('00000000-0000-0000-0000-000000000007', 'sla_breach_warning', 'SLA Breach Warning', 'Ticket TKT-202511-00001 will breach SLA in 2 hours', 'ticket', '30000000-0000-0000-0000-000000000001', false),
  ('00000000-0000-0000-0000-000000000002', 'operation_approval_required', 'Operation Awaiting Approval', 'Operation OPS-202511-00001 requires your approval', 'operation', '50000000-0000-0000-0000-000000000001', false),
  ('00000000-0000-0000-0000-000000000009', 'task_assigned', 'New Task Assigned', 'Task TSK-202511-00002 has been assigned to you', 'task', '40000000-0000-0000-0000-000000000002', false);

-- End of seed data
