-- Thank-you notes: the old Yes/No "Thank-you sent?" became two dates,
-- "Thank you Call/Text" and "Thank you E/Mailed". The app keeps those dates in the
-- "extra" jsonb column (08_family_extra.sql), so they need no columns of their own.
-- This only tidies up: it removes the old Yes/No column and the two date columns an
-- earlier version of this file added. Optional and safe to run more than once.

alter table public.gl_families drop column if exists thank_you_sent;
alter table public.gl_families drop column if exists thank_you_call;
alter table public.gl_families drop column if exists thank_you_mailed;
notify pgrst, 'reload schema';
