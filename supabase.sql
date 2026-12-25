create table public.votes (
  user_id uuid not null default auth.uid(),
  cat text not null check (cat in ('release','leak','fit')),
  song text not null check (char_length(song) <= 80),
  created_at timestamptz not null default now(),
  primary key (user_id, cat)  -- un singur vot pe categorie
);
alter table public.votes enable row level security;
grant select, insert on public.votes to authenticated;
-- fără politici de update/delete: votul nu se poate schimba
create policy "vot propriu" on public.votes for insert to authenticated with check (user_id = auth.uid());
create policy "vad votul meu" on public.votes for select to authenticated using (user_id = auth.uid());

create function public.top_songs() returns table (cat text, song text, votes int)
language sql security definer set search_path = public as
$$ select cat, song, count(*)::int from votes group by cat, song $$;
grant execute on function public.top_songs() to anon, authenticated;
