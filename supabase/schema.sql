-- MyVault : un coffre chiffré par utilisateur (chiffrement fait sur le téléphone)
create table if not exists public.vault(
  user_id uuid primary key references auth.users(id) on delete cascade,
  data text not null,
  updated_at timestamptz not null default now());
alter table public.vault enable row level security;
create policy "vault_own" on public.vault for all to authenticated
  using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
