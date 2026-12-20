# Deploy FlowPilot dashboard to Vercel

This is a static HTML dashboard. The CSS and application JavaScript are embedded in `index.html`, so no build command or framework is required.

## Deploy with the Vercel dashboard
1. Extract the ZIP file.
2. Create a new GitHub repository and upload the files from this folder (keep `index.html` and `vercel.json` at the repository root).
3. In Vercel, choose **Add New → Project** and import the GitHub repository.
4. Select **Other** as the framework preset if prompted.
5. Leave the Build Command and Output Directory empty/default; there is no build step.
6. Click **Deploy**. Vercel will serve `index.html` from the project root.

## Deploy with Vercel CLI
From the extracted project directory:

```bash
npm install -g vercel
vercel
```

Follow the prompts. To publish to production:

```bash
vercel --prod
```

## Notes
- Chart.js and Google Fonts are loaded from public CDNs, so those visual resources require internet access in the browser.
- The dashboard stores edits in browser `localStorage`; data is not shared between users or devices.
- `schema.sql` is a reference PostgreSQL schema only. This static prototype does not connect to a database or provide authentication. Add a backend, authentication, authorization, validation, and secure database configuration before using real business, financial, or employee data.
