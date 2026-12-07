create table if not exists public.moodify_state (
 user_id uuid references auth.users(id) on delete cascade,
 kind text check (kind in ('fav','lists','history','profile')),
 payload jsonb not null,
 primary key(user_id,kind)
);
alter table public.moodify_state enable row level security;
drop policy if exists own_state on public.moodify_state;
create policy own_state on public.moodify_state for all to authenticated using (auth.uid()=user_id) with check (auth.uid()=user_id);
grant select,insert,update,delete on public.moodify_state to authenticated;
revoke all on public.moodify_state from anon;
