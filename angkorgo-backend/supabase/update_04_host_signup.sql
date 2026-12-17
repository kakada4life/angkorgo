-- Update 4: choose "Traveler" or "Host" at sign-up
-- (run once in Supabase -> SQL Editor). Same code is already in schema_v1.sql.
--
-- * Every new account still starts as a traveler. Nobody can make themselves host.
-- * If the person signed up as "Host" (the app sends business name + phone),
--   a host application is created for them automatically, status 'pending'.
--   An admin approves it in the dashboard, which turns the account into a host.
-- * Done in the database (not the app) so it also works when Supabase asks
--   the person to confirm their email first.

create or replace function public.handle_new_user()
returns trigger language plpgsql security definer set search_path = public as $$
declare
  meta       jsonb := coalesce(new.raw_user_meta_data, '{}'::jsonb);
  business   text  := nullif(trim(meta->>'host_business_name'), '');
  host_phone text  := nullif(trim(meta->>'host_phone'), '');
begin
  insert into public.profiles (user_id, full_name, phone, created_at)
  values (new.id,
          coalesce(meta->>'full_name', split_part(new.email, '@', 1)),
          left(host_phone, 30),
          new.created_at)
  on conflict (user_id) do nothing;

  -- Signed up as a host: send the application (admin must still approve).
  if business is not null and host_phone is not null then
    insert into public.host_applications (user_id, business_name, phone, email)
    values (new.id, left(business, 100), left(host_phone, 30), new.email)
    on conflict do nothing;
  end if;

  return new;
end $$;
