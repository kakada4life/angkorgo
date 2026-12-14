-- Update 3: price is required for listings that take bookings
-- (run once in Supabase -> SQL Editor). Same code is already in schema_v1.sql.
--
-- * Hosts can't save a bookable listing without a price per person.
-- * Travelers can't book a place that has no price yet.
-- Old listings without a price keep working for browsing; the host must
-- add a price the next time they edit it, and they can't be booked until then.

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

-- Which bookable listings still need a price? (just shows them, changes nothing)
select place_id, place_name, host_id, status from public.places
 where bookable and price is null;
