begin;
alter table public.moodify_state drop constraint if exists moodify_state_kind_check;
alter table public.moodify_state add constraint moodify_state_kind_check check (kind in ('fav','lists','history','profile','listening'));
create or replace function public.moodify_sync_public() returns trigger language plpgsql security definer set search_path = '' as $$
begin
 if new.kind <> 'lists' then return new; end if;
 if jsonb_typeof(new.payload) <> 'array' then raise exception 'Invalid playlist list'; end if;
 update public.moodify_public_playlists p set name = left(btrim(x->>'name'),80), track_ids = x->'ids'
 from jsonb_array_elements(new.payload) x where p.owner_id = new.user_id and p.id::text = x->>'sharedId';
 delete from public.moodify_public_playlists p where p.owner_id = new.user_id and not exists (select 1 from jsonb_array_elements(new.payload) x where x->>'sharedId'=p.id::text);
 return new;
end $$;
revoke all on function public.moodify_sync_public() from public;
drop trigger if exists moodify_sync_public on public.moodify_state;
create trigger moodify_sync_public after insert or update on public.moodify_state for each row execute function public.moodify_sync_public();
create or replace function public.moodify_publish(p_id uuid,p_lists jsonb) returns uuid language plpgsql security definer set search_path = '' as $$
declare uid uuid := auth.uid(); item jsonb;
begin
 if uid is null then raise exception 'Authentication required'; end if;
 select x into item from jsonb_array_elements(p_lists) x where x->>'sharedId'=p_id::text limit 1;
 if item is null then raise exception 'Playlist missing'; end if;
 insert into public.moodify_public_playlists(id,owner_id,name,track_ids) values(p_id,uid,left(btrim(item->>'name'),80),item->'ids');
 insert into public.moodify_state(user_id,kind,payload) values(uid,'lists',p_lists) on conflict(user_id,kind) do update set payload=excluded.payload;
 return p_id;
end $$;
revoke all on function public.moodify_publish(uuid,jsonb) from public, anon;
grant execute on function public.moodify_publish(uuid,jsonb) to authenticated;
revoke insert on public.moodify_public_playlists from authenticated;
revoke insert (id,owner_id,name,track_ids) on public.moodify_public_playlists from authenticated;
commit;
