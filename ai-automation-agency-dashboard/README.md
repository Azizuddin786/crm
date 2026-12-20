# FlowPilot — AI Automation Agency Dashboard

A responsive, database-ready front-end prototype for an AI automation agency.

## Run locally
1. Download and unzip the project.
2. Open `index.html` in a modern browser. No build step is required.
3. The charts load Chart.js from jsDelivr, and fonts load from Google Fonts; an internet connection is needed for those assets.
4. The interface starts with clearly labelled illustrative sample data. Add/edit/delete records to try the workflows. Changes persist in this browser using `localStorage`.

## Included
- Executive overview with revenue, expenses, net profit, margin, active/new clients, leads and MRR.
- Sales, marketing, operations, finance, employees, efficiency, ROI, reports and settings views.
- Client, project, expense, sales and employee CRUD.
- Date-range filter, record search, CSV exports, delayed-project and spending alerts.
- Responsive sidebar and layouts.
- PostgreSQL starter schema in `schema.sql`.

## Important prototype limitations
- Sample figures are illustrative, not actual business performance. Some KPI/campaign/operational metrics are demonstration values.
- Data is local to one browser and is not shared, backed up, authenticated or encrypted as a production system.
- This is a front-end prototype, not a deployed multi-user SaaS. Do not enter confidential or real employee/financial data.
- Before production, connect a backend API and PostgreSQL, implement authentication, role-based access, server-side validation, audit logging, backups, access controls and monitoring. Keep secrets on the server, never in browser JavaScript.

## Suggested production architecture
Browser UI → authenticated API (e.g. Node.js/Express or Next.js route handlers) → PostgreSQL.
Use parameterized queries/ORM, migrations, server-side RBAC, secure session cookies, TLS, encrypted backups and environment variables.

## GitHub
```bash
git init
git add .
git commit -m "Initial FlowPilot agency dashboard"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/flowpilot-dashboard.git
git push -u origin main
```

## Vercel
1. Push the project to GitHub.
2. In Vercel, choose **Add New → Project** and import the repository.
3. Framework preset: **Other**. Build command: leave blank. Output directory: `.`.
4. Deploy. Vercel will serve `index.html` as a static site.
5. For a future backend, provision a managed PostgreSQL database, add server-only environment variables in Vercel Project Settings, and deploy API routes separately or in the same app. Never put database credentials in `app.js`.

## Calculation notes
- Net profit = revenue − expenses.
- Profit margin = net profit / revenue × 100 (0 when revenue is zero).
- Conversion rate = won deals / total leads × 100 (use the actual leads table in production).
- Cost per lead = marketing spend / leads (0 when leads is zero).
- Employee utilisation = productive hours / available hours × 100 (0 when available hours is zero).
- ROI = (return − investment) / investment × 100. Define “return” consistently; the prototype ROI view uses revenue less operating cost as return before subtracting the initial investment.
