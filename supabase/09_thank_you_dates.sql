-- Thank-you notes: the old Yes/No "Thank-you sent?" becomes two dates,
-- "Thank you Call/Text" and "Thank you E/Mailed" (blank until done).
-- Nothing is carried over from the old field (it was never used).
-- Safe to run more than once.

alter table public.gl_families add column if not exists thank_you_call date;
alter table public.gl_families add column if not exists thank_you_mailed date;
alter table public.gl_families drop column if exists thank_you_sent;
