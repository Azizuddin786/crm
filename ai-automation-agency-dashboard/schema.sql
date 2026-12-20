-- FlowPilot prototype database schema (PostgreSQL)
-- All tables include unique IDs and audit timestamps.
CREATE EXTENSION IF NOT EXISTS pgcrypto;
CREATE TABLE users (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(), full_name TEXT NOT NULL, email TEXT UNIQUE NOT NULL,
 password_hash TEXT NOT NULL, role TEXT NOT NULL DEFAULT 'owner', created_at TIMESTAMPTZ NOT NULL DEFAULT now(), updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE clients (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(), name TEXT NOT NULL, industry TEXT, contact_name TEXT, email TEXT,
 contract_value NUMERIC(14,2) NOT NULL DEFAULT 0, status TEXT NOT NULL DEFAULT 'Lead',
 created_at TIMESTAMPTZ NOT NULL DEFAULT now(), updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE leads (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(), client_id UUID REFERENCES clients(id) ON DELETE SET NULL,
 source TEXT NOT NULL, status TEXT NOT NULL DEFAULT 'New', qualified_at TIMESTAMPTZ, converted_at TIMESTAMPTZ,
 created_at TIMESTAMPTZ NOT NULL DEFAULT now(), updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE sales (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(), client_id UUID REFERENCES clients(id) ON DELETE SET NULL,
 lead_id UUID REFERENCES leads(id) ON DELETE SET NULL, amount NUMERIC(14,2) NOT NULL DEFAULT 0,
 status TEXT NOT NULL, source TEXT, closed_at DATE, created_at TIMESTAMPTZ NOT NULL DEFAULT now(), updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE employees (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(), full_name TEXT NOT NULL, role TEXT, salary NUMERIC(14,2) NOT NULL DEFAULT 0,
 available_hours NUMERIC(8,2) NOT NULL DEFAULT 0, productive_hours NUMERIC(8,2) NOT NULL DEFAULT 0, status TEXT NOT NULL DEFAULT 'Active',
 created_at TIMESTAMPTZ NOT NULL DEFAULT now(), updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE projects (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(), client_id UUID REFERENCES clients(id) ON DELETE SET NULL,
 name TEXT NOT NULL, owner_id UUID REFERENCES employees(id) ON DELETE SET NULL, budget NUMERIC(14,2) NOT NULL DEFAULT 0,
 status TEXT NOT NULL DEFAULT 'Planning', due_date DATE, progress SMALLINT NOT NULL DEFAULT 0 CHECK(progress BETWEEN 0 AND 100),
 created_at TIMESTAMPTZ NOT NULL DEFAULT now(), updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE tasks (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(), project_id UUID REFERENCES projects(id) ON DELETE CASCADE,
 assignee_id UUID REFERENCES employees(id) ON DELETE SET NULL, title TEXT NOT NULL, status TEXT NOT NULL DEFAULT 'Pending',
 due_date DATE, completed_at TIMESTAMPTZ, created_at TIMESTAMPTZ NOT NULL DEFAULT now(), updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE expenses (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(), category TEXT NOT NULL, description TEXT, amount NUMERIC(14,2) NOT NULL CHECK(amount>=0),
 expense_date DATE NOT NULL, created_at TIMESTAMPTZ NOT NULL DEFAULT now(), updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE invoices (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(), client_id UUID REFERENCES clients(id) ON DELETE SET NULL,
 invoice_number TEXT UNIQUE NOT NULL, amount NUMERIC(14,2) NOT NULL, status TEXT NOT NULL DEFAULT 'Draft',
 issued_at DATE, due_at DATE, paid_at DATE, created_at TIMESTAMPTZ NOT NULL DEFAULT now(), updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE marketing_campaigns (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(), name TEXT NOT NULL, channel TEXT NOT NULL, spend NUMERIC(14,2) NOT NULL DEFAULT 0,
 leads_generated INTEGER NOT NULL DEFAULT 0, conversions INTEGER NOT NULL DEFAULT 0, start_date DATE, end_date DATE,
 created_at TIMESTAMPTZ NOT NULL DEFAULT now(), updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE automation_metrics (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(), project_id UUID REFERENCES projects(id) ON DELETE SET NULL,
 measured_at TIMESTAMPTZ NOT NULL DEFAULT now(), uptime_pct NUMERIC(5,2), success_rate_pct NUMERIC(5,2),
 hours_saved NUMERIC(10,2), manual_work_reduction_pct NUMERIC(5,2), avg_response_minutes NUMERIC(10,2),
 created_at TIMESTAMPTZ NOT NULL DEFAULT now(), updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX idx_sales_closed_at ON sales(closed_at);
CREATE INDEX idx_expenses_date ON expenses(expense_date);
CREATE INDEX idx_projects_status_due ON projects(status,due_date);
CREATE INDEX idx_leads_source ON leads(source);
