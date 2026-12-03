begin;
create table public.catatan_offline (
  user_id uuid not null references auth.users(id) on delete cascade,
  id uuid not null,
  judul text not null check (char_length(btrim(judul)) between 1 and 100),
  isi text not null check (char_length(btrim(isi)) between 1 and 2000),
  tanggal date not null,
  deleted boolean not null default false,
  primary key (user_id, id)
);
alter table public.catatan_offline enable row level security;
revoke all on public.catatan_offline from public, anon, authenticated;
grant select, insert, update on public.catatan_offline to authenticated;
create policy baca_milik_sendiri on public.catatan_offline
  for select to authenticated using ((select auth.uid()) = user_id);
create policy tambah_milik_sendiri on public.catatan_offline
  for insert to authenticated with check ((select auth.uid()) = user_id);
create policy ubah_milik_sendiri on public.catatan_offline
  for update to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);
commit;
