const express = require('express');
const cors    = require('cors');
const fetch   = require('node-fetch');

const app  = express();
const PORT = process.env.PORT || 4000;

const SUPABASE_URL  = process.env.SUPABASE_URL  || 'https://nbkphumtvbfpnxjnatmj.supabase.co';
const SUPABASE_ANON = process.env.SUPABASE_ANON || 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im5ia3BodW10dmJmcG54am5hdG1qIiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODA5NTcyMTksImV4cCI6MjA5NjUzMzIxOX0.H7cEO4llLIb-q5ivloV6nB5ArJ_kAiV1SNesRhvhHYg';

const ENV = process.env.RAILWAY_ENVIRONMENT_NAME || 'local';

app.use(cors());
app.use(express.json());

const sbHeaders = {
  apikey: SUPABASE_ANON,
  Authorization: `Bearer ${SUPABASE_ANON}`,
};

async function sbQuery(table, params = '') {
  const res = await fetch(`${SUPABASE_URL}/rest/v1/${table}?${params}`, { headers: sbHeaders });
  if (!res.ok) throw new Error(`Supabase ${table}: ${res.status}`);
  return res.json();
}

app.get('/health', (req, res) => {
  res.json({ status: 'ok', environment: ENV, version: '1.0.0' });
});

app.get('/api/metrics', async (req, res) => {
  try { res.json(await sbQuery('metrics', 'order=id')); }
  catch (e) { res.status(500).json({ error: e.message }); }
});

app.get('/api/sales', async (req, res) => {
  try { res.json(await sbQuery('monthly_sales', 'order=id')); }
  catch (e) { res.status(500).json({ error: e.message }); }
});

app.get('/api/products', async (req, res) => {
  try { res.json(await sbQuery('top_products', 'order=revenue.desc')); }
  catch (e) { res.status(500).json({ error: e.message }); }
});

app.get('/api/orders', async (req, res) => {
  try { res.json(await sbQuery('recent_orders', 'order=created_at.desc')); }
  catch (e) { res.status(500).json({ error: e.message }); }
});

app.listen(PORT, () => console.log(`eyal6 backend [${ENV}] listening on :${PORT}`));
