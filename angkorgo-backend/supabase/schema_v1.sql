-- =====================================================================
-- AngkorGo backend v1 — the whole database for SRS version 1
--
-- HOW TO RUN: Supabase Dashboard -> SQL Editor -> New query -> paste
-- this whole file -> Run. It is safe to run again (it skips what exists).
--
-- What it does:
--   * creates every table from SRS section 7
--   * turns on Row Level Security and writes every rule (who can do what)
--   * adds triggers that enforce the business rules (SRS sections 3-6)
--   * adds admin functions that make decisions and log them
--   * creates the photo storage bucket
--
-- Make yourself admin after running (put your login email):
--   update public.profiles set role = 'admin'
--   where user_id = (select id from auth.users where email = 'you@example.com');
-- =====================================================================


-- ---------------------------------------------------------------------
-- 1. PROFILES (one per login account)
-- ---------------------------------------------------------------------
create table if not exists public.profiles (
  user_id    uuid primary key references auth.users(id) on delete cascade,
  full_name  text,
  phone      text,
  avatar_url text,
  role       text not null default 'traveler'
             check (role in ('traveler', 'host', 'admin')),
  suspended  boolean not null default false,
  suspend_reason text,  -- shown to the user in Settings
  created_at timestamptz not null default now()
);
alter table public.profiles add column if not exists suspend_reason text;

-- Every new signup gets a profile automatically (role = traveler).
-- Signing up as "Host" also sends a host application (update_04).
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

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();

-- Give profiles to accounts that already exist.
insert into public.profiles (user_id, full_name, created_at)
select id, split_part(email, '@', 1), created_at from auth.users
on conflict (user_id) do nothing;


-- ---------------------------------------------------------------------
-- 2. ROLE HELPERS (used by every rule below)
--    security definer = they can read profiles even when RLS would hide it
-- ---------------------------------------------------------------------
create or replace function public.my_role()
returns text language sql stable security definer set search_path = public as $$
  select role from public.profiles where user_id = auth.uid() and not suspended
$$;

create or replace function public.is_admin()
returns boolean language sql stable security definer set search_path = public as $$
  select coalesce(public.my_role() = 'admin', false)
$$;

create or replace function public.is_host()
returns boolean language sql stable security definer set search_path = public as $$
  select coalesce(public.my_role() in ('host', 'admin'), false)
$$;

-- logged in AND not suspended
create or replace function public.is_active()
returns boolean language sql stable security definer set search_path = public as $$
  select public.my_role() is not null
$$;

-- true if a place has no host, or its host is not suspended
create or replace function public.host_ok(h uuid)
returns boolean language sql stable security definer set search_path = public as $$
  select h is null or exists (
    select 1 from public.profiles where user_id = h and not suspended)
$$;


-- ---------------------------------------------------------------------
-- 3. HOST APPLICATIONS
-- ---------------------------------------------------------------------
create table if not exists public.host_applications (
  id            bigint generated always as identity primary key,
  user_id       uuid not null default auth.uid()
                references public.profiles(user_id) on delete cascade,
  business_name text not null,
  phone         text not null,
  email         text not null,
  description   text,
  status        text not null default 'pending'
                check (status in ('pending', 'approved', 'rejected')),
  reject_reason text,
  reviewed_by   uuid references public.profiles(user_id),
  reviewed_at   timestamptz,
  created_at    timestamptz not null default now()
);
-- only one waiting application per person
create unique index if not exists host_app_one_pending
  on public.host_applications (user_id) where status = 'pending';


-- ---------------------------------------------------------------------
-- 4. PLACES (table already exists — add the new columns)
-- ---------------------------------------------------------------------
alter table public.places
  add column if not exists host_id       uuid references public.profiles(user_id) on delete set null,
  add column if not exists price         numeric(10, 2) check (price >= 0),
  add column if not exists opening_hours text,
  add column if not exists contact_phone text,
  add column if not exists contact_email text,
  add column if not exists bookable      boolean not null default false,
  add column if not exists max_people    int not null default 20 check (max_people between 1 and 100),
  add column if not exists status        text not null default 'pending'
             check (status in ('pending', 'approved', 'rejected', 'suspended')),
  add column if not exists reject_reason text,
  add column if not exists created_at    timestamptz not null default now();

-- Places that were there before hosts existed stay visible.
update public.places set status = 'approved'
where host_id is null and status = 'pending';

create table if not exists public.place_photos (
  id         bigint generated always as identity primary key,
  place_id   bigint not null references public.places(place_id) on delete cascade,
  url        text not null,
  sort_order int not null default 0
);

-- returns the host of a place (bypasses RLS)
create or replace function public.place_host(pid bigint)
returns uuid language sql stable security definer set search_path = public as $$
  select host_id from public.places where place_id = pid
$$;


-- ---------------------------------------------------------------------
-- 5. BOOKMARKS (saved_places already exists) + MY TRIP
-- ---------------------------------------------------------------------
create table if not exists public.trip_items (
  id         bigint generated always as identity primary key,
  user_id    uuid not null default auth.uid() references public.profiles(user_id) on delete cascade,
  place_id   bigint not null references public.places(place_id) on delete cascade,
  visit_date date,
  note       text check (char_length(note) <= 500),
  created_at timestamptz not null default now(),
  unique (user_id, place_id, visit_date)
);


-- ---------------------------------------------------------------------
-- 6. BOOKINGS (date only, no time — PM decision 1 Dec 2026)
-- ---------------------------------------------------------------------
create table if not exists public.bookings (
  booking_id     bigint generated always as identity primary key,
  place_id       bigint not null references public.places(place_id) on delete cascade,
  user_id        uuid not null default auth.uid() references public.profiles(user_id) on delete cascade,
  host_id        uuid references public.profiles(user_id) on delete set null,
  booking_date   date not null,
  people         int not null check (people >= 1),
  message        text check (char_length(message) <= 500),
  status         text not null default 'pending'
                 check (status in ('pending', 'accepted', 'declined', 'cancelled')),
  decline_reason text,
  finished_at    timestamptz,  -- traveler tapped "Finish trip"
  created_at     timestamptz not null default now(),
  updated_at     timestamptz not null default now()
);
alter table public.bookings add column if not exists finished_at timestamptz;


-- ---------------------------------------------------------------------
-- 7. REVIEWS (may already exist from the example — add new columns)
-- ---------------------------------------------------------------------
create table if not exists public.reviews (
  review_id  bigint generated always as identity primary key,
  place_id   bigint not null references public.places(place_id) on delete cascade,
  user_id    uuid not null default auth.uid() references auth.users(id) on delete cascade,
  user_email text,
  rating     int not null check (rating between 1 and 5),
  comment    text,
  created_at timestamptz not null default now()
);
alter table public.reviews
  add column if not exists reviewer_name text,
  add column if not exists verified      boolean not null default false,
  add column if not exists host_reply    text,
  add column if not exists host_reply_at timestamptz,
  add column if not exists updated_at    timestamptz;
-- one review per traveler per place
create unique index if not exists reviews_one_per_user
  on public.reviews (place_id, user_id);


-- ---------------------------------------------------------------------
-- 8. REPORTS (on reviews or places) + ADMIN LOG
-- ---------------------------------------------------------------------
create table if not exists public.reports (
  report_id   bigint generated always as identity primary key,
  reporter_id uuid not null default auth.uid() references public.profiles(user_id) on delete cascade,
  target_type text not null check (target_type in ('review', 'place')),
  target_id   bigint not null,
  reason      text not null check (reason in
              ('fake', 'offensive', 'spam', 'scam', 'unsafe', 'wrong_info', 'bad_treatment', 'other')),
  details     text check (char_length(details) <= 1000),
  status      text not null default 'open' check (status in ('open', 'upheld', 'rejected')),
  admin_note  text,
  decided_by  uuid references public.profiles(user_id),
  decided_at  timestamptz,
  created_at  timestamptz not null default now()
);
-- a person reports the same review only once, ever
create unique index if not exists reports_once_per_review
  on public.reports (reporter_id, target_id) where target_type = 'review';
-- a person has at most one open report per place
create unique index if not exists reports_one_open_per_place
  on public.reports (reporter_id, target_id) where target_type = 'place' and status = 'open';

create table if not exists public.admin_actions (
  id          bigint generated always as identity primary key,
  admin_id    uuid not null references public.profiles(user_id),
  action      text not null,
  target_type text not null,
  target_id   text not null,
  reason      text,
  created_at  timestamptz not null default now()
);


-- =====================================================================
-- BUSINESS RULE TRIGGERS
-- (auth.uid() is null when you run SQL yourself in the dashboard, so
--  those runs are always allowed)
-- =====================================================================

-- Profiles: nobody but an admin changes role or suspended.
create or replace function public.profiles_guard()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  if auth.uid() is null or public.is_admin() then return new; end if;
  if new.role is distinct from old.role
     or new.suspended is distinct from old.suspended
     or new.suspend_reason is distinct from old.suspend_reason
     or new.user_id <> old.user_id then
    raise exception 'You cannot change your role or account status';
  end if;
  return new;
end $$;
drop trigger if exists profiles_guard on public.profiles;
create trigger profiles_guard before update on public.profiles
  for each row execute function public.profiles_guard();


-- Places: hosts can't set status; edits go back to pending.
create or replace function public.places_guard()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  if auth.uid() is null or public.is_admin() then return new; end if;

  -- A listing that takes bookings needs a price (it feeds host earnings).
  if new.bookable and new.price is null then
    raise exception 'Please set a price per person. It is required when travelers can book this listing.';
  end if;

  if tg_op = 'INSERT' then
    new.host_id := auth.uid();
    new.status := 'pending';
    new.reject_reason := null;
    return new;
  end if;

  -- UPDATE by the host
  new.host_id := old.host_id;
  if new.status is distinct from old.status then
    raise exception 'Only an admin can change a place''s status';
  end if;
  if old.status <> 'suspended' and (
       new.place_name  is distinct from old.place_name  or
       new.place_desc  is distinct from old.place_desc  or
       new.place_photo_url is distinct from old.place_photo_url or
       new.place_mood  is distinct from old.place_mood  or
       new.place_cats  is distinct from old.place_cats  or
       new.price       is distinct from old.price) then
    new.status := 'pending';        -- admin must check it again
    new.reject_reason := null;
  end if;
  return new;
end $$;
drop trigger if exists places_guard on public.places;
create trigger places_guard before insert or update on public.places
  for each row execute function public.places_guard();


-- Bookings: valid requests only, and only the allowed status changes.
create or replace function public.bookings_guard()
returns trigger language plpgsql security definer set search_path = public as $$
declare p record;
begin
  if auth.uid() is null then return new; end if;

  if tg_op = 'INSERT' then
    if not public.is_active() then raise exception 'Your account cannot make bookings'; end if;
    select * into p from public.places where place_id = new.place_id;
    if not found or p.status <> 'approved' or not public.host_ok(p.host_id) then
      raise exception 'This place is not available';
    end if;
    if not p.bookable then raise exception 'This place does not take bookings'; end if;
    if p.price is null then raise exception 'This place has no price yet, so it cannot be booked'; end if;
    if new.booking_date < current_date then raise exception 'Booking date cannot be in the past'; end if;
    if new.people > p.max_people then
      raise exception 'Maximum % people for this place', p.max_people;
    end if;
    new.user_id := auth.uid();
    new.host_id := p.host_id;
    new.status := 'pending';
    new.decline_reason := null;
    return new;
  end if;

  -- UPDATE
  new.updated_at := now();
  if public.is_admin() then return new; end if;

  if new.place_id <> old.place_id or new.user_id <> old.user_id
     or new.host_id is distinct from old.host_id
     or new.booking_date <> old.booking_date or new.people <> old.people
     or new.message is distinct from old.message then
    raise exception 'A booking cannot be edited, only cancelled or answered';
  end if;

  if auth.uid() = old.user_id then
    if new.finished_at is distinct from old.finished_at then
      -- traveler: finish a confirmed trip (on or after the trip date)
      if old.status <> 'accepted' or new.status <> old.status
         or old.finished_at is not null then
        raise exception 'You can only finish a confirmed trip';
      end if;
      if old.booking_date > (now() at time zone 'Asia/Phnom_Penh')::date then
        raise exception 'You can finish this trip on the trip day';
      end if;
      new.finished_at := now();
      return new;
    end if;
    -- traveler: cancel
    if new.status <> 'cancelled' or old.status not in ('pending', 'accepted') then
      raise exception 'You can only cancel a pending or accepted booking';
    end if;
    if old.finished_at is not null then
      raise exception 'This trip is already finished';
    end if;
    if old.booking_date < current_date then
      raise exception 'This booking date has already passed';
    end if;
  elsif auth.uid() = old.host_id then
    -- host: accept or decline a pending request
    if new.finished_at is distinct from old.finished_at then
      raise exception 'Only the traveler can finish a trip';
    end if;
    if old.status <> 'pending' or new.status not in ('accepted', 'declined') then
      raise exception 'You can only accept or decline a pending booking';
    end if;
  else
    raise exception 'Not allowed';
  end if;
  return new;
end $$;
drop trigger if exists bookings_guard on public.bookings;
create trigger bookings_guard before insert or update on public.bookings
  for each row execute function public.bookings_guard();


-- Reviews: anti-abuse limits, Verified visit badge, host replies.
create or replace function public.reviews_guard()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  if auth.uid() is null then return new; end if;

  if new.comment is not null and char_length(new.comment) > 1000 then
    raise exception 'Review is too long (max 1000 characters)';
  end if;

  if tg_op = 'INSERT' then
    if not public.is_active() then raise exception 'Your account cannot write reviews'; end if;
    if (select created_at from auth.users where id = auth.uid()) > now() - interval '24 hours' then
      raise exception 'New accounts can write reviews after 24 hours';
    end if;
    if (select count(*) from public.reviews
        where user_id = auth.uid() and created_at > now() - interval '1 day') >= 5 then
      raise exception 'You can write at most 5 reviews per day';
    end if;
    new.user_id := auth.uid();
    new.reviewer_name := (select full_name from public.profiles where user_id = auth.uid());
    new.verified := exists (select 1 from public.bookings
                            where user_id = auth.uid() and place_id = new.place_id
                              and status = 'accepted');
    new.host_reply := null;
    new.host_reply_at := null;
    return new;
  end if;

  -- UPDATE
  if public.is_admin() then return new; end if;

  if auth.uid() = old.user_id then
    -- author: only rating and comment
    if new.place_id <> old.place_id or new.user_id <> old.user_id
       or new.verified <> old.verified
       or new.host_reply is distinct from old.host_reply then
      raise exception 'You can only change your rating and comment';
    end if;
    new.updated_at := now();
  elsif auth.uid() = public.place_host(old.place_id) then
    -- host of the place: only the reply
    if new.rating <> old.rating or new.comment is distinct from old.comment
       or new.place_id <> old.place_id or new.user_id <> old.user_id
       or new.verified <> old.verified then
      raise exception 'Hosts can only reply to a review';
    end if;
    if new.host_reply is not null and char_length(new.host_reply) > 1000 then
      raise exception 'Reply is too long (max 1000 characters)';
    end if;
    new.host_reply_at := now();
  else
    raise exception 'Not allowed';
  end if;
  return new;
end $$;
drop trigger if exists reviews_guard on public.reviews;
create trigger reviews_guard before insert or update on public.reviews
  for each row execute function public.reviews_guard();


-- Reports: anti report-bombing limits (SRS section 6).
create or replace function public.reports_guard()
returns trigger language plpgsql security definer set search_path = public as $$
declare v_owner uuid;
begin
  if auth.uid() is null then return new; end if;
  if not public.is_active() then raise exception 'Your account cannot send reports'; end if;

  if new.target_type = 'review' then
    select user_id into v_owner from public.reviews where review_id = new.target_id;
    if not found then raise exception 'Review not found'; end if;
    if v_owner = auth.uid() then raise exception 'You cannot report your own review'; end if;
  else
    if not exists (select 1 from public.places where place_id = new.target_id) then
      raise exception 'Place not found';
    end if;
    if public.place_host(new.target_id) = auth.uid() then
      raise exception 'You cannot report your own place';
    end if;
  end if;

  if (select count(*) from public.reports
      where reporter_id = auth.uid() and created_at > now() - interval '1 day') >= 5 then
    raise exception 'You can send at most 5 reports per day';
  end if;

  -- extra limits for hosts reporting reviews
  if public.my_role() = 'host' and new.target_type = 'review' then
    if (select count(*) from public.reports
        where reporter_id = auth.uid() and target_type = 'review' and status = 'open') >= 3 then
      raise exception 'You already have 3 open review reports. Wait for the admin first.';
    end if;
    if char_length(coalesce(new.details, '')) < 20 then
      raise exception 'Please explain the problem (at least 20 characters)';
    end if;
  end if;

  new.reporter_id := auth.uid();
  new.status := 'open';
  new.admin_note := null;
  new.decided_by := null;
  new.decided_at := null;
  return new;
end $$;
drop trigger if exists reports_guard on public.reports;
create trigger reports_guard before insert on public.reports
  for each row execute function public.reports_guard();


-- =====================================================================
-- ROW LEVEL SECURITY (who can see / change which rows)
-- =====================================================================
alter table public.profiles          enable row level security;
alter table public.host_applications enable row level security;
alter table public.places            enable row level security;
alter table public.place_photos      enable row level security;
alter table public.saved_places      enable row level security;
alter table public.trip_items        enable row level security;
alter table public.bookings          enable row level security;
alter table public.reviews           enable row level security;
alter table public.reports           enable row level security;
alter table public.admin_actions     enable row level security;

-- Remove old policies on these tables so the rules below are the only ones.
do $$
declare r record;
begin
  for r in
    select policyname, tablename from pg_policies
    where schemaname = 'public' and tablename in
      ('profiles', 'host_applications', 'places', 'place_photos', 'saved_places',
       'trip_items', 'bookings', 'reviews', 'reports', 'admin_actions')
  loop
    execute format('drop policy %I on public.%I', r.policyname, r.tablename);
  end loop;
end $$;

-- profiles
create policy "read own profile or admin" on public.profiles for select
  to authenticated using (user_id = auth.uid() or public.is_admin());
create policy "edit own profile or admin" on public.profiles for update
  to authenticated using (user_id = auth.uid() or public.is_admin())
  with check (user_id = auth.uid() or public.is_admin());

-- host_applications
create policy "apply as yourself" on public.host_applications for insert
  to authenticated with check (user_id = auth.uid() and status = 'pending' and public.is_active());
create policy "read own application or admin" on public.host_applications for select
  to authenticated using (user_id = auth.uid() or public.is_admin());

-- places
create policy "see approved places, own places, or all as admin" on public.places for select
  to anon, authenticated using (
    (status = 'approved' and public.host_ok(host_id))
    or host_id = auth.uid()
    or public.is_admin());
create policy "hosts add places" on public.places for insert
  to authenticated with check (public.is_host());
create policy "hosts edit own places" on public.places for update
  to authenticated using (host_id = auth.uid() or public.is_admin())
  with check (host_id = auth.uid() or public.is_admin());
create policy "hosts delete own places" on public.places for delete
  to authenticated using (host_id = auth.uid() or public.is_admin());

-- place_photos (follow the place)
create policy "see photos of visible places" on public.place_photos for select
  to anon, authenticated using (exists (select 1 from public.places p where p.place_id = place_photos.place_id));
create policy "host adds photos to own place" on public.place_photos for insert
  to authenticated with check (public.place_host(place_id) = auth.uid() or public.is_admin());
create policy "host removes photos from own place" on public.place_photos for delete
  to authenticated using (public.place_host(place_id) = auth.uid() or public.is_admin());

-- saved_places (bookmarks) and trip_items: private
create policy "own bookmarks" on public.saved_places for all
  to authenticated using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "own trip" on public.trip_items for all
  to authenticated using (user_id = auth.uid()) with check (user_id = auth.uid());

-- bookings
create policy "see own bookings, bookings at my places, or all as admin" on public.bookings for select
  to authenticated using (user_id = auth.uid() or host_id = auth.uid() or public.is_admin());
create policy "travelers request bookings" on public.bookings for insert
  to authenticated with check (user_id = auth.uid());
create policy "traveler cancels, host answers" on public.bookings for update
  to authenticated using (user_id = auth.uid() or host_id = auth.uid() or public.is_admin());

-- reviews
create policy "signed-in users read reviews" on public.reviews for select
  to authenticated using (true);
create policy "write own review" on public.reviews for insert
  to authenticated with check (user_id = auth.uid());
create policy "author edits, host replies" on public.reviews for update
  to authenticated using (user_id = auth.uid() or public.place_host(place_id) = auth.uid() or public.is_admin());
create policy "author or admin deletes" on public.reviews for delete
  to authenticated using (user_id = auth.uid() or public.is_admin());

-- reports
create policy "send reports as yourself" on public.reports for insert
  to authenticated with check (reporter_id = auth.uid());
create policy "see own reports or all as admin" on public.reports for select
  to authenticated using (reporter_id = auth.uid() or public.is_admin());

-- admin_actions: admins read; written only by the admin functions below
create policy "admins read the log" on public.admin_actions for select
  to authenticated using (public.is_admin());


-- =====================================================================
-- ADMIN FUNCTIONS (call from the app with supabase.rpc('name', params))
-- Each checks the caller is admin and writes to admin_actions.
-- =====================================================================
create or replace function public.log_admin(p_action text, p_type text, p_id text, p_reason text)
returns void language sql security definer set search_path = public as $$
  insert into public.admin_actions (admin_id, action, target_type, target_id, reason)
  values (auth.uid(), p_action, p_type, p_id, p_reason)
$$;
revoke execute on function public.log_admin(text, text, text, text) from public, anon, authenticated;

-- Approve or reject a host application.
create or replace function public.admin_decide_host_application(p_id bigint, p_approve boolean, p_reason text default null)
returns void language plpgsql security definer set search_path = public as $$
declare v_user uuid;
begin
  if not public.is_admin() then raise exception 'Admins only'; end if;
  if not p_approve and coalesce(trim(p_reason), '') = '' then
    raise exception 'A reason is required to reject';
  end if;
  update public.host_applications
     set status = case when p_approve then 'approved' else 'rejected' end,
         reject_reason = case when p_approve then null else p_reason end,
         reviewed_by = auth.uid(), reviewed_at = now()
   where id = p_id and status = 'pending'
   returning user_id into v_user;
  if v_user is null then raise exception 'Application not found or already decided'; end if;
  if p_approve then
    update public.profiles set role = 'host' where user_id = v_user and role = 'traveler';
  end if;
  perform public.log_admin(case when p_approve then 'approve_host' else 'reject_host' end,
                           'host_application', p_id::text, p_reason);
end $$;

-- Approve, reject or suspend (hide) a place.
create or replace function public.admin_set_place_status(p_place_id bigint, p_status text, p_reason text default null)
returns void language plpgsql security definer set search_path = public as $$
begin
  if not public.is_admin() then raise exception 'Admins only'; end if;
  if p_status not in ('approved', 'rejected', 'suspended', 'pending') then
    raise exception 'Unknown status %', p_status;
  end if;
  if p_status in ('rejected', 'suspended') and coalesce(trim(p_reason), '') = '' then
    raise exception 'A reason is required';
  end if;
  update public.places
     set status = p_status,
         reject_reason = case when p_status = 'approved' then null else p_reason end
   where place_id = p_place_id;
  if not found then raise exception 'Place not found'; end if;
  perform public.log_admin('place_' || p_status, 'place', p_place_id::text, p_reason);
end $$;

-- Decide a report. Upholding a review report removes the review.
create or replace function public.admin_decide_report(p_report_id bigint, p_uphold boolean, p_note text default null)
returns void language plpgsql security definer set search_path = public as $$
declare r public.reports;
begin
  if not public.is_admin() then raise exception 'Admins only'; end if;
  select * into r from public.reports where report_id = p_report_id and status = 'open';
  if not found then raise exception 'Report not found or already decided'; end if;

  if p_uphold and r.target_type = 'review' then
    delete from public.reviews where review_id = r.target_id;
    -- close every other open report on the same review too
    update public.reports
       set status = 'upheld', admin_note = p_note, decided_by = auth.uid(), decided_at = now()
     where target_type = 'review' and target_id = r.target_id and status = 'open';
  else
    update public.reports
       set status = case when p_uphold then 'upheld' else 'rejected' end,
           admin_note = p_note, decided_by = auth.uid(), decided_at = now()
     where report_id = p_report_id;
  end if;
  -- For an upheld PLACE report, the admin then uses admin_set_place_status
  -- or admin_set_suspended to act on it.
  perform public.log_admin(case when p_uphold then 'uphold_report' else 'reject_report' end,
                           r.target_type, r.target_id::text, p_note);
end $$;

-- Suspend or unsuspend any user.
create or replace function public.admin_set_suspended(p_user_id uuid, p_suspended boolean, p_reason text default null)
returns void language plpgsql security definer set search_path = public as $$
begin
  if not public.is_admin() then raise exception 'Admins only'; end if;
  if p_user_id = auth.uid() then raise exception 'You cannot suspend yourself'; end if;
  if p_suspended and coalesce(trim(p_reason), '') = '' then
    raise exception 'A reason is required to suspend';
  end if;
  update public.profiles
     set suspended = p_suspended,
         suspend_reason = case when p_suspended then trim(p_reason) else null end
   where user_id = p_user_id;
  if not found then raise exception 'User not found'; end if;
  perform public.log_admin(case when p_suspended then 'suspend_user' else 'unsuspend_user' end,
                           'user', p_user_id::text, p_reason);
end $$;

-- Reporter track record (SRS A7): reports sent, upheld, rejected.
create or replace function public.admin_reporter_stats(p_user_id uuid)
returns table (sent bigint, upheld bigint, rejected bigint, open bigint)
language plpgsql stable security definer set search_path = public as $$
begin
  if not public.is_admin() then raise exception 'Admins only'; end if;
  return query
    select count(*),
           count(*) filter (where status = 'upheld'),
           count(*) filter (where status = 'rejected'),
           count(*) filter (where status = 'open')
    from public.reports where reporter_id = p_user_id;
end $$;


-- =====================================================================
-- READ HELPERS FOR THE APP
-- =====================================================================

-- Rating, review count and bookmark count per approved place.
create or replace view public.place_stats as
select p.place_id,
       coalesce(round(avg(r.rating)::numeric, 1), 0) as avg_rating,
       count(distinct r.review_id)                   as review_count,
       (select count(*) from public.saved_places s where s.place_id = p.place_id) as bookmark_count
from public.places p
left join public.reviews r on r.place_id = p.place_id
where p.status = 'approved'
group by p.place_id;
grant select on public.place_stats to anon, authenticated;

-- Places near a GPS point, closest first (respects the places rules).
create or replace function public.nearby_places(lat double precision, lng double precision,
                                                max_km double precision default 50)
returns setof public.places language sql stable as $$
  select p.* from public.places p
  cross join lateral (
    select 6371 * 2 * asin(sqrt(
             power(sin(radians(p.latitude - lat) / 2), 2) +
             cos(radians(lat)) * cos(radians(p.latitude)) *
             power(sin(radians(p.longitude - lng) / 2), 2))) as km
  ) d
  where p.latitude is not null and p.longitude is not null
    and d.km <= max_km
  order by d.km
$$;


-- =====================================================================
-- PHOTO STORAGE
-- =====================================================================
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('place-photos', 'place-photos', true, 5242880,
        array['image/jpeg', 'image/png', 'image/webp'])
on conflict (id) do nothing;

drop policy if exists "hosts upload to own folder" on storage.objects;
create policy "hosts upload to own folder" on storage.objects for insert
  to authenticated with check (
    bucket_id = 'place-photos'
    and (storage.foldername(name))[1] = auth.uid()::text
    and public.is_host());

drop policy if exists "hosts delete own photos" on storage.objects;
create policy "hosts delete own photos" on storage.objects for delete
  to authenticated using (
    bucket_id = 'place-photos'
    and (storage.foldername(name))[1] = auth.uid()::text);

-- Done.
