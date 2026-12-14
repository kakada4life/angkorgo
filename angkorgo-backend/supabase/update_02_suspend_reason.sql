-- Update 2: show suspended users WHY they were suspended
-- (run once in Supabase -> SQL Editor). Same code is already in schema_v1.sql.
--
-- Adds profiles.suspend_reason. The admin "Suspend" button fills it in,
-- "Restore" clears it. Users can read their own reason but not change it.

alter table public.profiles add column if not exists suspend_reason text;

-- Users still can't change role / suspended / suspend_reason themselves.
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

-- Suspend or unsuspend any user (now also saves the reason).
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

-- Users who were suspended before this update: copy their latest reason
-- from the admin log so they see it too.
update public.profiles p
   set suspend_reason = (
     select a.reason from public.admin_actions a
      where a.action = 'suspend_user' and a.target_id = p.user_id::text
      order by a.created_at desc limit 1)
 where p.suspended and p.suspend_reason is null;
