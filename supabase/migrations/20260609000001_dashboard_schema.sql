-- Dashboard schema for eyal6 project

-- KPI metrics table
create table if not exists metrics (
  id serial primary key,
  name text not null,
  value numeric not null,
  unit text,
  change_pct numeric,
  period text,
  created_at timestamptz default now()
);

-- Monthly sales data
create table if not exists monthly_sales (
  id serial primary key,
  month text not null,
  revenue numeric not null,
  orders integer not null,
  year integer not null default 2025
);

-- Top products
create table if not exists top_products (
  id serial primary key,
  name text not null,
  category text,
  sales integer not null,
  revenue numeric not null,
  stock integer not null
);

-- Recent orders
create table if not exists recent_orders (
  id serial primary key,
  customer text not null,
  product text not null,
  amount numeric not null,
  status text not null check (status in ('completed','pending','cancelled')),
  country text,
  created_at timestamptz default now()
);

-- Enable RLS and allow public read (for the demo dashboard)
alter table metrics enable row level security;
alter table monthly_sales enable row level security;
alter table top_products enable row level security;
alter table recent_orders enable row level security;

create policy "Public read metrics" on metrics for select using (true);
create policy "Public read monthly_sales" on monthly_sales for select using (true);
create policy "Public read top_products" on top_products for select using (true);
create policy "Public read recent_orders" on recent_orders for select using (true);

-- Seed: KPI metrics
insert into metrics (name, value, unit, change_pct, period) values
  ('Total Revenue',   284500, 'USD',  12.4, 'vs last month'),
  ('Active Users',      8741, null,    5.2, 'vs last month'),
  ('New Orders',        1293, null,    8.7, 'vs last month'),
  ('Avg Order Value',  220.1, 'USD',  -2.1, 'vs last month');

-- Seed: Monthly sales
insert into monthly_sales (month, revenue, orders, year) values
  ('Jan', 198000, 901, 2025),
  ('Feb', 212000, 963, 2025),
  ('Mar', 245000, 1102, 2025),
  ('Apr', 231000, 1045, 2025),
  ('May', 267000, 1198, 2025),
  ('Jun', 284500, 1293, 2025);

-- Seed: Top products
insert into top_products (name, category, sales, revenue, stock) values
  ('Pro Wireless Headphones', 'Electronics',  412, 82400, 145),
  ('Smart Fitness Watch',     'Wearables',    389, 77800,  82),
  ('USB-C Laptop Stand',      'Accessories',  541, 32460, 312),
  ('Mechanical Keyboard',     'Electronics',  298, 59600,  67),
  ('Webcam 4K Ultra',         'Electronics',  274, 49320,  93);

-- Seed: Recent orders
insert into recent_orders (customer, product, amount, status, country, created_at) values
  ('Alice Martin',   'Pro Wireless Headphones', 199.99, 'completed', 'France',        now() - interval '2 hours'),
  ('James Okafor',   'Smart Fitness Watch',     199.99, 'pending',   'Nigeria',       now() - interval '4 hours'),
  ('Sofia Alvarez',  'USB-C Laptop Stand',       59.99, 'completed', 'Spain',         now() - interval '6 hours'),
  ('Chen Wei',       'Mechanical Keyboard',     199.99, 'completed', 'China',         now() - interval '8 hours'),
  ('Lena Müller',    'Webcam 4K Ultra',         179.99, 'cancelled', 'Germany',       now() - interval '10 hours'),
  ('Marco Rossi',    'Pro Wireless Headphones', 199.99, 'pending',   'Italy',         now() - interval '12 hours'),
  ('Priya Sharma',   'Smart Fitness Watch',     199.99, 'completed', 'India',         now() - interval '14 hours'),
  ('Tom Walker',     'USB-C Laptop Stand',       59.99, 'completed', 'United States', now() - interval '16 hours');
