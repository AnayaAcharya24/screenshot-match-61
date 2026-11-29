ALTER TABLE public.registrations
  ADD COLUMN IF NOT EXISTS leader_degree text NOT NULL DEFAULT '',
  ADD COLUMN IF NOT EXISTS partner_degree text NOT NULL DEFAULT '',
  ADD COLUMN IF NOT EXISTS leader_ug_eligible boolean NOT NULL DEFAULT false,
  ADD COLUMN IF NOT EXISTS partner_ug_eligible boolean NOT NULL DEFAULT false,
  ADD COLUMN IF NOT EXISTS rules_accepted boolean NOT NULL DEFAULT false,
  ADD COLUMN IF NOT EXISTS rules_accepted_at timestamptz,
  ADD COLUMN IF NOT EXISTS consent_at timestamptz;

ALTER TABLE public.email_queue
  ADD COLUMN IF NOT EXISTS error_details text;