-- Fixed e-shop database setup for Supabase
-- Run in Supabase Dashboard -> SQL Editor -> New query.
-- Imports only source columns; Excel's automatically calculated display columns are omitted.

create table if not exists public.customers (
  id bigint primary key,
  first_name text not null,
  last_name text not null,
  email text unique not null,
  phone text
);

create table if not exists public.products (
  id bigint primary key,
  name text not null,
  category text,
  unit_price numeric(12,2) not null check (unit_price >= 0),
  brand text,
  stock integer not null default 0 check (stock >= 0)
);

create table if not exists public.orders (
  id bigint primary key,
  order_date date not null,
  customer_id bigint not null references public.customers(id),
  status text not null
);

create table if not exists public.order_items (
  id bigint primary key,
  order_id bigint not null references public.orders(id) on delete cascade,
  product_id bigint not null references public.products(id),
  unit_price numeric(12,2) not null check (unit_price >= 0),
  quantity integer not null check (quantity > 0),
  line_total numeric(12,2) generated always as (unit_price * quantity) stored
);

create table if not exists public.roles (
  id bigint primary key,
  name text not null unique,
  permissions_description text
);

create table if not exists public.staff_users (
  id bigint primary key,
  login text not null unique,
  full_name text not null,
  department text
);

create table if not exists public.user_roles (
  id bigint primary key,
  user_id bigint not null references public.staff_users(id) on delete cascade,
  role_id bigint not null references public.roles(id),
  unique (user_id, role_id)
);


insert into public.customers (id, first_name, last_name, email, phone) values
  (1001, 'Anna', 'Novotná', 'anna.novotna@example.cz', '+420 601 111 201'),
  (1002, 'Tomáš', 'Dvořák', 'tomas.dvorak@example.cz', '+420 601 111 202'),
  (1003, 'Eliška', 'Svobodová', 'eliska.svobodova@example.cz', '+420 601 111 203'),
  (1004, 'Jakub', 'Černý', 'jakub.cerny@example.cz', '+420 601 111 204'),
  (1005, 'Tereza', 'Procházková', 'tereza.prochazkova@example.cz', '+420 601 111 205'),
  (1006, 'Matěj', 'Kučera', 'matej.kucera@example.cz', '+420 601 111 206'),
  (1007, 'Adéla', 'Veselá', 'adela.vesela@example.cz', '+420 601 111 207'),
  (1008, 'Filip', 'Horák', 'filip.horak@example.cz', '+420 601 111 208'),
  (1009, 'Natálie', 'Němcová', 'natalie.nemcova@example.cz', '+420 601 111 209'),
  (1010, 'Ondřej', 'Pokorný', 'ondrej.pokorny@example.cz', '+420 601 111 210'),
  (1011, 'Karolína', 'Marek', 'karolina.marek@example.cz', '+420 601 111 211'),
  (1012, 'Adam', 'Pospíšil', 'adam.pospisil@example.cz', '+420 601 111 212'),
  (1013, 'Sofie', 'Hájek', 'sofie.hajek@example.cz', '+420 601 111 213'),
  (1014, 'David', 'Král', 'david.kral@example.cz', '+420 601 111 214'),
  (1015, 'Laura', 'Benešová', 'laura.benesova@example.cz', '+420 601 111 215')
on conflict do nothing;


insert into public.products (id, name, category, unit_price, brand, stock) values
  (2001, 'Bezdrátová myš', 'Příslušenství', 499, 'LogiTech', 32),
  (2002, 'Mechanická klávesnice', 'Příslušenství', 1890, 'KeyPro', 18),
  (2003, 'USB-C kabel', 'Kabely', 199, 'Connect', 75),
  (2004, 'Powerbanka 20 000 mAh', 'Napájení', 899, 'Volt', 24),
  (2005, 'Sluchátka Bluetooth', 'Audio', 1490, 'Soundly', 21),
  (2006, 'Webkamera HD', 'Příslušenství', 1090, 'ViewIt', 15),
  (2007, 'Monitor 24 palců', 'Monitory', 3490, 'ViewIt', 12),
  (2008, 'Podložka pod myš', 'Příslušenství', 249, 'DeskMate', 48),
  (2009, 'Reproduktor mini', 'Audio', 790, 'Soundly', 27),
  (2010, 'Nabíječka  USB-C', 'Napájení', 599, 'Volt', 39),
  (2011, 'SSD disk 1 TB', 'Úložiště', 2190, 'DataFast', 14),
  (2012, 'Flash disk 128 GB', 'Úložiště', 349, 'DataFast', 53),
  (2013, 'Stojan na notebook', 'Příslušenství', 690, 'DeskMate', 19),
  (2014, 'HDMI kabel', 'Kabely', 279, 'Connect', 61),
  (2015, 'Mikrofon USB', 'Audio', 1290, 'Soundly', 11)
on conflict do nothing;


insert into public.orders (id, order_date, customer_id, status) values
  (3001, '2026-01-08', 1001, 'Zpracovává se'),
  (3002, '2026-01-13', 1002, 'Zaplaceno'),
  (3003, '2026-01-18', 1003, 'Zaplaceno'),
  (3004, '2026-01-23', 1004, 'Zaplaceno'),
  (3005, '2026-01-28', 1005, 'Zpracovává se'),
  (3006, '2026-02-02', 1006, 'Zaplaceno'),
  (3007, '2026-02-07', 1007, 'Zaplaceno'),
  (3008, '2026-02-12', 1008, 'Zaplaceno'),
  (3009, '2026-02-17', 1009, 'Zpracovává se'),
  (3010, '2026-02-22', 1010, 'Zaplaceno'),
  (3011, '2026-02-27', 1011, 'Zaplaceno'),
  (3012, '2026-03-04', 1012, 'Zaplaceno'),
  (3013, '2026-03-09', 1013, 'Zpracovává se'),
  (3014, '2026-03-14', 1014, 'Zaplaceno'),
  (3015, '2026-03-19', 1015, 'Zaplaceno')
on conflict do nothing;


insert into public.order_items (id, order_id, product_id, unit_price, quantity) values
  (4001, 3001, 2001, 499, 2),
  (4002, 3001, 2003, 199, 1),
  (4003, 3002, 2002, 1890, 1),
  (4004, 3002, 2008, 249, 2),
  (4005, 3003, 2005, 1490, 1),
  (4006, 3003, 2010, 599, 1),
  (4007, 3004, 2007, 3490, 1),
  (4008, 3005, 2012, 349, 3),
  (4009, 3005, 2014, 279, 2),
  (4010, 3006, 2011, 2190, 1),
  (4011, 3006, 2003, 199, 2),
  (4012, 3007, 2004, 899, 1),
  (4013, 3008, 2009, 790, 2),
  (4014, 3008, 2008, 249, 1),
  (4015, 3009, 2015, 1290, 1),
  (4016, 3010, 2006, 1090, 1),
  (4017, 3010, 2001, 499, 1),
  (4018, 3011, 2013, 690, 2),
  (4019, 3012, 2002, 1890, 1),
  (4020, 3012, 2005, 1490, 1),
  (4021, 3013, 2014, 279, 3),
  (4022, 3014, 2010, 599, 2),
  (4023, 3014, 2012, 349, 1),
  (4024, 3015, 2007, 3490, 1),
  (4025, 3015, 2003, 199, 2),
  (4026, 3001, 2012, 349, 1),
  (4027, 3004, 2008, 249, 1),
  (4028, 3007, 2003, 199, 2),
  (4029, 3011, 2009, 790, 1),
  (4030, 3013, 2001, 499, 1)
on conflict do nothing;


insert into public.roles (id, name, permissions_description) values
(1, 'Administrátor', 'Správa uživatelů, rolí, všech dat a nastavení systému.'),
  (2, 'Editor', 'Vkládání a úprava zákazníků, produktů a objednávek.'),
  (3, 'Čtenář', 'Pouze čtení dat a prohlížení dashboardu.'),
  (4, 'Účetní', 'Přístup k objednávkám, cenám a finančním reportům.'),
  (5, 'Skladník', 'Správa skladových zásob a položek objednávek.'),
  (6, 'Manažer', 'Přístup k reportům a přehledům výkonu.'),
  (7, 'Podpora', 'Čtení zákaznických údajů a stavu objednávek.'),
  (8, 'Marketing', 'Čtení souhrnných statistik a produktového katalogu.'),
  (9, 'Auditor', 'Kontrola dat bez možnosti jejich úprav.'),
  (10, 'Správce katalogu', 'Správa produktů, kategorií a cen.'),
  (11, 'Operátor objednávek', 'Zpracování a aktualizace objednávek.'),
  (12, 'Analytik', 'Analýza prodejů a tvorba reportů.'),
  (13, 'Vedoucí skladu', 'Dohled nad skladovými zásobami.'),
  (14, 'Vedoucí obchodu', 'Přístup k zákazníkům a obchodním výsledkům.'),
  (15, 'Host', 'Omezený přístup k vybraným veřejným informacím.')
on conflict do nothing;


insert into public.staff_users (id, login, full_name, department) values
  (5001, 'anovotna', 'Anna Novotná', 'Obchod'),
  (5002, 'tdvorak', 'Tomáš Dvořák', 'IT'),
  (5003, 'esvobodova', 'Eliška Svobodová', 'Marketing'),
  (5004, 'jcerny', 'Jakub Černý', 'Sklad'),
  (5005, 'tprochazkova', 'Tereza Procházková', 'Finance'),
  (5006, 'mkucera', 'Matěj Kučera', 'IT'),
  (5007, 'avesela', 'Adéla Veselá', 'Obchod'),
  (5008, 'fhorak', 'Filip Horák', 'Sklad'),
  (5009, 'nnemcova', 'Natálie Němcová', 'Marketing'),
  (5010, 'opokorny', 'Ondřej Pokorný', 'Finance'),
  (5011, 'kmarkova', 'Korolina Markova', 'Obchod'),
  (5012, 'apospisil', 'Adam Pospíšil', 'IT'),
  (5013, 'shajek', 'Sofie Hájek', 'Marketing'),
  (5014, 'dkral', 'David Král', 'Sklad'),
  (5015, 'lbenesova', 'Laura Benešová', 'Finance')
on conflict do nothing;


insert into public.user_roles (id, user_id, role_id) values
  (6001, 5001, 1),
  (6002, 5001, 2),
  (6003, 5002, 2),
  (6004, 5002, 6),
  (6005, 5003, 8),
  (6006, 5004, 5),
  (6007, 5005, 4),
  (6008, 5006, 1),
  (6009, 5007, 2),
  (6010, 5008, 13),
  (6011, 5009, 8),
  (6012, 5010, 4),
  (6013, 5011, 14),
  (6014, 5012, 12),
  (6015, 5013, 3)
on conflict do nothing;

-- Helpful views for the e-shop dashboard
create or replace view public.orders_with_totals as
select o.id, o.order_date, o.customer_id,
       c.first_name || ' ' || c.last_name as customer_name,
       o.status,
       coalesce(sum(oi.line_total), 0)::numeric(12,2) as total_price
from public.orders o
join public.customers c on c.id = o.customer_id
left join public.order_items oi on oi.order_id = o.id
group by o.id, o.order_date, o.customer_id, c.first_name, c.last_name, o.status;

create or replace view public.sales_by_category as
select p.category, coalesce(sum(oi.line_total), 0)::numeric(12,2) as revenue
from public.order_items oi
join public.products p on p.id = oi.product_id
group by p.category;

create or replace view public.orders_by_status as
select status, count(*)::integer as order_count
from public.orders
group by status;

create or replace view public.monthly_sales as
select date_trunc('month', o.order_date)::date as month,
       coalesce(sum(oi.line_total), 0)::numeric(12,2) as revenue
from public.orders o
join public.order_items oi on oi.order_id = o.id
group by date_trunc('month', o.order_date)::date
order by month;

create or replace view public.shop_dashboard as
select
  coalesce((select sum(total_price) from public.orders_with_totals), 0)::numeric(12,2) as total_revenue,
  (select count(*) from public.orders)::integer as order_count,
  (select count(*) from public.customers)::integer as customer_count,
  (select count(*) from public.products)::integer as product_count;

-- Configure Row Level Security policies before exposing these tables to public users.
