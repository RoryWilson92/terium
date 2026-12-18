-- A human-readable name for each board, set from the app or the SQL editor. Boards never send it,
-- and changing it is not a new layout or config.
alter table public.sensors
  add column label text check (char_length(label) between 1 and 60);

grant update (label) on public.sensors to authenticated;
