-- ============================================
-- ACTUALIZAR ESQUEMA DE SUPABASE AUTH
-- De versión 2018 a versión moderna
-- ============================================

-- 1. CREAR TABLA auth.identities (falta completamente)
-- ============================================
CREATE TABLE IF NOT EXISTS auth.identities (
    provider_id text NOT NULL,
    user_id uuid NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    identity_data jsonb NOT NULL,
    provider text NOT NULL,
    last_sign_in_at timestamp with time zone,
    created_at timestamp with time zone DEFAULT NOW(),
    updated_at timestamp with time zone DEFAULT NOW(),
    email text,
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    CONSTRAINT identities_pkey PRIMARY KEY (id),
    CONSTRAINT identities_provider_id_provider_unique UNIQUE (provider_id, provider)
);

CREATE INDEX IF NOT EXISTS identities_user_id_idx ON auth.identities(user_id);
CREATE INDEX IF NOT EXISTS identities_email_idx ON auth.identities(email);

-- 2. CREAR TABLA auth.sessions (falta completamente)
-- ============================================
CREATE TABLE IF NOT EXISTS auth.sessions (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id uuid NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    created_at timestamp with time zone DEFAULT NOW(),
    updated_at timestamp with time zone DEFAULT NOW(),
    factor_id uuid,
    aal text,
    not_after timestamp with time zone,
    refreshed_at timestamp with time zone,
    user_agent text,
    ip inet,
    tag text
);

CREATE INDEX IF NOT EXISTS sessions_user_id_idx ON auth.sessions(user_id);
CREATE INDEX IF NOT EXISTS sessions_not_after_idx ON auth.sessions(not_after);

-- 3. ACTUALIZAR TABLA auth.refresh_tokens
-- ============================================
ALTER TABLE auth.refresh_tokens ADD COLUMN IF NOT EXISTS session_id uuid REFERENCES auth.sessions(id) ON DELETE CASCADE;
ALTER TABLE auth.refresh_tokens ADD COLUMN IF NOT EXISTS parent text;

CREATE INDEX IF NOT EXISTS refresh_tokens_session_id_idx ON auth.refresh_tokens(session_id);
CREATE INDEX IF NOT EXISTS refresh_tokens_parent_idx ON auth.refresh_tokens(parent);

-- 4. CREAR TABLA auth.mfa_factors (falta completamente)
-- ============================================
CREATE TABLE IF NOT EXISTS auth.mfa_factors (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id uuid NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    friendly_name text,
    factor_type text NOT NULL,
    status text NOT NULL,
    created_at timestamp with time zone DEFAULT NOW(),
    updated_at timestamp with time zone DEFAULT NOW(),
    secret text,
    phone text,
    last_challenged_at timestamp with time zone,
    web_authn_credential jsonb,
    web_authn_aaguid uuid
);

CREATE INDEX IF NOT EXISTS mfa_factors_user_id_idx ON auth.mfa_factors(user_id);
CREATE INDEX IF NOT EXISTS factor_id_created_at_idx ON auth.mfa_factors(user_id, created_at);

-- 5. CREAR TABLA auth.mfa_challenges (falta completamente)
-- ============================================
CREATE TABLE IF NOT EXISTS auth.mfa_challenges (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    factor_id uuid NOT NULL REFERENCES auth.mfa_factors(id) ON DELETE CASCADE,
    created_at timestamp with time zone DEFAULT NOW(),
    verified_at timestamp with time zone,
    ip_address inet,
    otp_code text,
    web_authn_session_data jsonb
);

CREATE INDEX IF NOT EXISTS mfa_challenge_created_at_idx ON auth.mfa_challenges(created_at DESC);

-- 6. CREAR TABLA auth.mfa_amr_claims (falta completamente)
-- ============================================
CREATE TABLE IF NOT EXISTS auth.mfa_amr_claims (
    session_id uuid NOT NULL REFERENCES auth.sessions(id) ON DELETE CASCADE,
    created_at timestamp with time zone DEFAULT NOW(),
    updated_at timestamp with time zone DEFAULT NOW(),
    authentication_method text NOT NULL,
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    CONSTRAINT mfa_amr_claims_session_id_authentication_method_pkey UNIQUE (session_id, authentication_method)
);

-- 7. CREAR TABLA auth.sso_providers (falta completamente)
-- ============================================
CREATE TABLE IF NOT EXISTS auth.sso_providers (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    resource_id text,
    created_at timestamp with time zone DEFAULT NOW(),
    updated_at timestamp with time zone DEFAULT NOW(),
    CONSTRAINT sso_providers_resource_id_key UNIQUE (resource_id)
);

-- 8. CREAR TABLA auth.sso_domains (falta completamente)
-- ============================================
CREATE TABLE IF NOT EXISTS auth.sso_domains (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    sso_provider_id uuid NOT NULL REFERENCES auth.sso_providers(id) ON DELETE CASCADE,
    domain text NOT NULL,
    created_at timestamp with time zone DEFAULT NOW(),
    updated_at timestamp with time zone DEFAULT NOW(),
    CONSTRAINT sso_domains_domain_idx UNIQUE (domain)
);

CREATE INDEX IF NOT EXISTS sso_domains_sso_provider_id_idx ON auth.sso_domains(sso_provider_id);

-- 9. CREAR TABLA auth.saml_providers (falta completamente)
-- ============================================
CREATE TABLE IF NOT EXISTS auth.saml_providers (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    sso_provider_id uuid NOT NULL REFERENCES auth.sso_providers(id) ON DELETE CASCADE,
    entity_id text NOT NULL,
    metadata_xml text NOT NULL,
    metadata_url text,
    attribute_mapping jsonb,
    created_at timestamp with time zone DEFAULT NOW(),
    updated_at timestamp with time zone DEFAULT NOW(),
    name_id_format text,
    CONSTRAINT saml_providers_entity_id_key UNIQUE (entity_id)
);

CREATE INDEX IF NOT EXISTS saml_providers_sso_provider_id_idx ON auth.saml_providers(sso_provider_id);

-- 10. CREAR TABLA auth.saml_relay_states (falta completamente)
-- ============================================
CREATE TABLE IF NOT EXISTS auth.saml_relay_states (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    sso_provider_id uuid NOT NULL REFERENCES auth.sso_providers(id) ON DELETE CASCADE,
    request_id text NOT NULL,
    for_email text,
    redirect_to text,
    created_at timestamp with time zone DEFAULT NOW(),
    updated_at timestamp with time zone DEFAULT NOW(),
    flow_state_id uuid,
    CONSTRAINT saml_relay_states_request_id_key UNIQUE (request_id)
);

CREATE INDEX IF NOT EXISTS saml_relay_states_sso_provider_id_idx ON auth.saml_relay_states(sso_provider_id);
CREATE INDEX IF NOT EXISTS saml_relay_states_for_email_idx ON auth.saml_relay_states(for_email);
CREATE INDEX IF NOT EXISTS saml_relay_states_created_at_idx ON auth.saml_relay_states(created_at DESC);

-- 11. CREAR TABLA auth.flow_state (falta completamente)
-- ============================================
CREATE TABLE IF NOT EXISTS auth.flow_state (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id uuid,
    auth_code text NOT NULL,
    code_challenge_method text NOT NULL,
    code_challenge text NOT NULL,
    provider_type text NOT NULL,
    provider_access_token text,
    provider_refresh_token text,
    created_at timestamp with time zone DEFAULT NOW(),
    updated_at timestamp with time zone DEFAULT NOW(),
    authentication_method text NOT NULL,
    auth_code_issued_at timestamp with time zone
);

CREATE INDEX IF NOT EXISTS flow_state_created_at_idx ON auth.flow_state(created_at DESC);
CREATE INDEX IF NOT EXISTS idx_auth_code ON auth.flow_state(auth_code);
CREATE INDEX IF NOT EXISTS idx_user_id_auth_method ON auth.flow_state(user_id, authentication_method);

-- 12. CREAR TABLA auth.one_time_tokens (nueva en versiones recientes)
-- ============================================
CREATE TABLE IF NOT EXISTS auth.one_time_tokens (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id uuid NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    token_type text NOT NULL,
    token_hash text NOT NULL,
    relates_to text NOT NULL,
    created_at timestamp with time zone DEFAULT NOW() NOT NULL,
    updated_at timestamp with time zone DEFAULT NOW() NOT NULL,
    CONSTRAINT one_time_tokens_token_hash_token_type_key UNIQUE (token_hash, token_type)
);

CREATE INDEX IF NOT EXISTS one_time_tokens_relates_to_hash_idx ON auth.one_time_tokens(token_hash, relates_to);
CREATE INDEX IF NOT EXISTS one_time_tokens_user_id_token_type_key ON auth.one_time_tokens(user_id, token_type);

-- 13. ACTUALIZAR TABLA auth.users con columnas faltantes
-- ============================================
ALTER TABLE auth.users ADD COLUMN IF NOT EXISTS phone text UNIQUE;
ALTER TABLE auth.users ADD COLUMN IF NOT EXISTS phone_confirmed_at timestamp with time zone;
ALTER TABLE auth.users ADD COLUMN IF NOT EXISTS phone_change text;
ALTER TABLE auth.users ADD COLUMN IF NOT EXISTS phone_change_token text;
ALTER TABLE auth.users ADD COLUMN IF NOT EXISTS phone_change_sent_at timestamp with time zone;
ALTER TABLE auth.users ADD COLUMN IF NOT EXISTS confirmed_at timestamp with time zone;
ALTER TABLE auth.users ADD COLUMN IF NOT EXISTS email_change_token_current text;
ALTER TABLE auth.users ADD COLUMN IF NOT EXISTS email_change_confirm_status smallint;
ALTER TABLE auth.users ADD COLUMN IF NOT EXISTS banned_until timestamp with time zone;
ALTER TABLE auth.users ADD COLUMN IF NOT EXISTS reauthentication_token text;
ALTER TABLE auth.users ADD COLUMN IF NOT EXISTS reauthentication_sent_at timestamp with time zone;
ALTER TABLE auth.users ADD COLUMN IF NOT EXISTS is_sso_user boolean DEFAULT false NOT NULL;
ALTER TABLE auth.users ADD COLUMN IF NOT EXISTS deleted_at timestamp with time zone;
ALTER TABLE auth.users ADD COLUMN IF NOT EXISTS is_anonymous boolean DEFAULT false NOT NULL;

-- Crear índices faltantes en auth.users
CREATE INDEX IF NOT EXISTS users_instance_id_idx ON auth.users(instance_id);
CREATE INDEX IF NOT EXISTS users_is_anonymous_idx ON auth.users(is_anonymous);
CREATE INDEX IF NOT EXISTS users_email_partial_idx ON auth.users(email) WHERE is_sso_user = false;

-- 14. DAR PERMISOS
-- ============================================
GRANT USAGE ON SCHEMA auth TO supabase_auth_admin, postgres, authenticator;
GRANT ALL ON ALL TABLES IN SCHEMA auth TO supabase_auth_admin, postgres;
GRANT ALL ON ALL SEQUENCES IN SCHEMA auth TO supabase_auth_admin, postgres;
GRANT SELECT ON ALL TABLES IN SCHEMA auth TO authenticator;

-- 15. INSERTAR NUEVAS MIGRACIONES
-- ============================================
INSERT INTO auth.schema_migrations (version) VALUES
('20230904170000'),
('20230904180000'),
('20230904190000')
ON CONFLICT (version) DO NOTHING;

-- ============================================
-- SCRIPT COMPLETADO
-- ============================================
-- Ahora el esquema de auth está actualizado
-- ============================================
