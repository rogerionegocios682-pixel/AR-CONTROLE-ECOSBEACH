-- Novo projeto Supabase exclusivo do controle-ar-condicionado. Não reutilizar o PDV.
create extension if not exists pgcrypto;
create table if not exists public.equipments(
 id uuid primary key default gen_random_uuid(), name text not null, sector text not null,
 reference text, btus integer check(btus is null or btus>0), brand text, model text,
 purchase_date date, status text not null default 'funcionando' check(status in('funcionando','quebrado','manutencao','inativo')),
 created_at timestamptz not null default now(), updated_at timestamptz not null default now());
create table if not exists public.maintenance_records(
 id uuid primary key default gen_random_uuid(), equipment_id uuid references public.equipments(id),
 sector text not null, technician_name text not null, technician_cpf text not null check(technician_cpf ~ '^[0-9]{11}$'),
 service_type text not null check(service_type in('Limpeza de tela','Limpeza de condensadora','Troca de condensadora','Manutenção corretiva','Outro')),
 description text not null, photo_url text, created_at timestamptz not null default now());
create table if not exists public.company_settings(
 id integer primary key check(id=1), name text, cnpj text, address text, phone text, email text, manager text, logo_url text,
 updated_at timestamptz not null default now());
create index if not exists idx_maintenance_created on public.maintenance_records(created_at desc);
create index if not exists idx_maintenance_equipment on public.maintenance_records(equipment_id,created_at desc);
alter table public.equipments enable row level security;
alter table public.maintenance_records enable row level security;
alter table public.company_settings enable row level security;
-- ATENÇÃO: políticas abertas apenas para MVP interno sem login. Antes de expor publicamente,
-- ativar Supabase Auth e restringir por usuário/empresa.
drop policy if exists "mvp equipments" on public.equipments;
drop policy if exists "mvp maintenance" on public.maintenance_records;
drop policy if exists "mvp company" on public.company_settings;
create policy "mvp equipments" on public.equipments for all using(true) with check(true);
create policy "mvp maintenance" on public.maintenance_records for all using(true) with check(true);
create policy "mvp company" on public.company_settings for all using(true) with check(true);
insert into public.equipments(name,sector,reference,status)
select name,sector,reference,'funcionando' from (values
('Escritório','Escritório','AR-01'),('Recepção','Recepção','AR-02'),
('Salão do restaurante 1','Salão do restaurante','AR-03'),('Salão do restaurante 2','Salão do restaurante','AR-04')) v(name,sector,reference)
where not exists(select 1 from public.equipments e where e.reference=v.reference);
insert into public.equipments(name,sector,reference,status)
select 'Apartamento '||lpad(i::text,2,'0'),'Apartamento '||lpad(i::text,2,'0'),'AR-'||lpad((i+4)::text,2,'0'),'funcionando'
from generate_series(1,24)i
where not exists(select 1 from public.equipments e where e.reference='AR-'||lpad((i+4)::text,2,'0'));
insert into public.company_settings(id) values(1) on conflict(id) do nothing;
