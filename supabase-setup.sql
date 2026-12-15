-- Jalankan di Supabase: SQL Editor > New query > Run
create table if not exists kv (
  col  text not null,
  id   text not null,
  data jsonb not null default '{}',
  primary key (col, id)
);
alter table kv enable row level security;
create policy "akses aplikasi rapor" on kv for all to anon using (true) with check (true);
