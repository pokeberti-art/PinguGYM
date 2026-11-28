-- PinguGym: tabella dati + regole di sicurezza (RLS)
-- Supabase > SQL Editor > New query > incolla tutto > Run
-- Funziona sia in un progetto nuovo sia nello stesso progetto di DragonGym (la tabella è separata).

create table if not exists public.pingugym_docs (
  owner      uuid        not null default auth.uid() references auth.users(id) on delete cascade,
  path       text        not null,
  data       jsonb       not null,
  updated_at timestamptz not null default now(),
  primary key (owner, path)
);

alter table public.pingugym_docs enable row level security;

drop policy if exists "pingugym leggi i tuoi dati"     on public.pingugym_docs;
drop policy if exists "pingugym crea i tuoi dati"      on public.pingugym_docs;
drop policy if exists "pingugym modifica i tuoi dati"  on public.pingugym_docs;
drop policy if exists "pingugym cancella i tuoi dati"  on public.pingugym_docs;

create policy "pingugym leggi i tuoi dati"    on public.pingugym_docs for select using (auth.uid() = owner);
create policy "pingugym crea i tuoi dati"     on public.pingugym_docs for insert with check (auth.uid() = owner);
create policy "pingugym modifica i tuoi dati" on public.pingugym_docs for update using (auth.uid() = owner) with check (auth.uid() = owner);
create policy "pingugym cancella i tuoi dati" on public.pingugym_docs for delete using (auth.uid() = owner);
