create table public.ls_scores (
  id bigint generated always as identity primary key,
  player text not null check (char_length(player) between 8 and 40),
  name text not null check (char_length(btrim(name)) between 1 and 14),
  secs integer not null check (secs between 10 and 7200),
  kills integer not null check (kills >= 0 and kills <= secs * 15),
  created_at timestamptz not null default now()
);
create index ls_scores_rank on public.ls_scores (player, secs desc, kills desc);
alter table public.ls_scores enable row level security;
revoke all on public.ls_scores from anon, authenticated;
grant select on public.ls_scores to anon, authenticated;
grant insert (player, name, secs, kills) on public.ls_scores to anon, authenticated;
create policy "ls read" on public.ls_scores for select to anon, authenticated using (true);
create policy "ls insert" on public.ls_scores for insert to anon, authenticated with check (true);
create function public.ls_rate_limit() returns trigger language plpgsql set search_path = '' as $$
begin
  if exists (select 1 from public.ls_scores where player = new.player and created_at > now() - interval '8 seconds') then
    raise exception 'too many scores';
  end if;
  return new;
end $$;
create trigger ls_rate before insert on public.ls_scores for each row execute function public.ls_rate_limit();
create view public.ls_top with (security_invoker = true) as
  select distinct on (player) player, name, secs, kills from public.ls_scores order by player, secs desc, kills desc;
revoke all on public.ls_top from anon, authenticated;
grant select on public.ls_top to anon, authenticated;
