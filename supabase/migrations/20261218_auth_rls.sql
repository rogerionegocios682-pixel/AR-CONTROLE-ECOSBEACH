-- Restringir acesso somente a usuários autenticados (Supabase Auth).
-- ORDEM SEGURA: 1) criar usuário admin em Authentication > Users;
-- 2) publicar a versão com tela de login; 3) só então executar este SQL.
-- Executar antes disso tranca o app atual (anon) e ninguém entra.
drop policy if exists "mvp equipments" on public.equipments;
drop policy if exists "mvp maintenance" on public.maintenance_records;
drop policy if exists "mvp company" on public.company_settings;
drop policy if exists "auth equipments" on public.equipments;
drop policy if exists "auth maintenance" on public.maintenance_records;
drop policy if exists "auth company" on public.company_settings;
create policy "auth equipments" on public.equipments
  for all to authenticated using (true) with check (true);
create policy "auth maintenance" on public.maintenance_records
  for all to authenticated using (true) with check (true);
create policy "auth company" on public.company_settings
  for all to authenticated using (true) with check (true);
-- Conferência: deve retornar 28
select count(*) as equipamentos from public.equipments;
