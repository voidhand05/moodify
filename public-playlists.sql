create table if not exists public.moodify_public_playlists (
 id uuid primary key default gen_random_uuid(),
 owner_id uuid not null references auth.users(id) on delete cascade,
 name text not null check (char_length(name) between 1 and 80),
 track_ids jsonb not null check (jsonb_typeof(track_ids) = 'array' and octet_length(track_ids::text) <= 16000),
 created_at timestamptz not null default now()
);
alter table public.moodify_public_playlists enable row level security;
revoke all on public.moodify_public_playlists from anon, authenticated;
grant select (id,name,track_ids,created_at) on public.moodify_public_playlists to anon, authenticated;
grant insert (id,owner_id,name,track_ids), delete on public.moodify_public_playlists to authenticated;
drop policy if exists public_read on public.moodify_public_playlists;
create policy public_read on public.moodify_public_playlists for select to anon, authenticated using (true);
drop policy if exists owner_insert on public.moodify_public_playlists;
create policy owner_insert on public.moodify_public_playlists for insert to authenticated with check (auth.uid() = owner_id);
drop policy if exists owner_delete on public.moodify_public_playlists;
create policy owner_delete on public.moodify_public_playlists for delete to authenticated using (auth.uid() = owner_id);
