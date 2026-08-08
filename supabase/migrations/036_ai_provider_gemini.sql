-- 036_ai_provider_gemini.sql — Add Gemini as a supported AI provider.
--
-- The original CHECK constraint on ai_configs.provider only allowed
-- 'openai' and 'anthropic'. This migration replaces it to also accept
-- 'gemini' (Google's Generative Language API).
--
-- Idempotent — safe to run multiple times.

ALTER TABLE ai_configs
  DROP CONSTRAINT IF EXISTS ai_configs_provider_check;

ALTER TABLE ai_configs
  ADD CONSTRAINT ai_configs_provider_check
  CHECK (provider IN ('openai', 'anthropic', 'gemini'));
