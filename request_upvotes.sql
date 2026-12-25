-- Run this in the Supabase SQL Editor.
-- Visitors can add one upvote at a time to a request, and can't edit anything else.

create or replace function public.increment_upvote(request_id bigint)
returns integer
language sql
security definer
set search_path = ''
as $$
  update public.requests
  set upvotes = coalesce(upvotes, 0) + 1
  where id = request_id
  returning upvotes;
$$;

revoke execute on function public.increment_upvote(bigint) from public;
grant execute on function public.increment_upvote(bigint) to anon, authenticated;

-- This rule let anyone rewrite any request
drop policy if exists "Public Requests Update" on public.requests;
