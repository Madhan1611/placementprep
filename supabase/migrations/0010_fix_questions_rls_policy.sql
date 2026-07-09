-- 0010_fix_questions_rls_policy.sql
-- Real root cause of "No questions available for this topic yet." on
-- every topic in every category (not just the ECE/Mechanical/Civil/EEE
-- branches): 0002_rls_policies.sql enabled row level security on
-- `questions` (line "alter table public.questions enable row level
-- security") but never created a SELECT policy for `authenticated`.
--
-- GRANT and RLS are two independent layers. GRANT (added in 0009) only
-- controls whether a role may attempt to read a table/columns at all.
-- RLS then filters which *rows* are visible. With row level security
-- enabled and zero policies defined, Postgres returns zero rows to every
-- non-owner role -- silently, with no error -- regardless of what
-- columns are granted. That's exactly the symptom reported: no
-- "permission denied" error, just an empty result for every topic.
--
-- Fix: add an explicit SELECT policy scoped to active questions only,
-- matching the same row filter questions_public already applies. This
-- does NOT weaken the answer-leakage protection: the 0009 column-level
-- grant to `authenticated` only covers non-answer columns (id, topic_id,
-- question_text, option_a-d, difficulty, is_active, created_at) --
-- correct_option and explanation still have zero grant to authenticated,
-- so even a direct query against the base table (bypassing
-- questions_public entirely) cannot read them.

create policy "questions_select_active" on public.questions
  for select
  to authenticated
  using (is_active = true);
