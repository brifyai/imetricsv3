-- ============================================
-- CREAR USUARIO COMPLETO: Camilo Alegria
-- ============================================
-- Este script crea el usuario en auth.users Y en la tabla users
-- Ejecutar en Supabase SQL Editor
-- ============================================

-- PASO 1: Crear usuario en auth.users
-- --------------------------------------------------
-- IMPORTANTE: Reemplaza 'TU_PASSWORD_AQUI' con la contraseña deseada

DO $$
DECLARE
  user_id uuid;
  user_email text := 'camiloalegriabarra@gmail.com';
  user_password text := 'Antonito26$';  -- Cambiar por la contraseña deseada
BEGIN
  -- Crear usuario en auth.users
  INSERT INTO auth.users (
    instance_id,
    id,
    aud,
    role,
    email,
    encrypted_password,
    email_confirmed_at,
    recovery_sent_at,
    last_sign_in_at,
    raw_app_meta_data,
    raw_user_meta_data,
    created_at,
    updated_at,
    confirmation_token,
    email_change,
    email_change_token_new,
    recovery_token
  ) VALUES (
    '00000000-0000-0000-0000-000000000000',
    gen_random_uuid(),
    'authenticated',
    'authenticated',
    user_email,
    crypt(user_password, gen_salt('bf')),
    NOW(),
    NOW(),
    NOW(),
    '{"provider":"email","providers":["email"]}'::jsonb,
    '{"full_name":"Camilo Alegria"}'::jsonb,
    NOW(),
    NOW(),
    '',
    '',
    '',
    ''
  )
  RETURNING id INTO user_id;

  -- Crear identidad en auth.identities
  INSERT INTO auth.identities (
    id,
    user_id,
    identity_data,
    provider,
    last_sign_in_at,
    created_at,
    updated_at
  ) VALUES (
    gen_random_uuid(),
    user_id,
    format('{"sub":"%s","email":"%s"}', user_id::text, user_email)::jsonb,
    'email',
    NOW(),
    NOW(),
    NOW()
  );

  -- Crear perfil en tabla users
  INSERT INTO users (
    id,
    email,
    full_name,
    role,
    is_active,
    preferences,
    metadata
  ) VALUES (
    user_id,
    user_email,
    'Camilo Alegria',
    'admin',
    true,
    '{"theme": "light", "language": "es"}'::jsonb,
    '{"created_by": "sql_script"}'::jsonb
  );

  -- Crear configuración del usuario
  INSERT INTO user_settings (
    user_id,
    theme,
    language,
    timezone,
    email_notifications,
    default_date_range,
    custom_settings
  ) VALUES (
    user_id,
    'light',
    'es',
    'America/Santiago',
    true,
    'last_7_days',
    '{}'::jsonb
  );

  RAISE NOTICE 'Usuario creado exitosamente con ID: %', user_id;
  RAISE NOTICE 'Email: %', user_email;
  RAISE NOTICE 'Puedes iniciar sesión ahora';

END $$;

-- ============================================
-- VERIFICACIÓN
-- ============================================

-- Verificar usuario en auth.users
SELECT 
  id,
  email,
  email_confirmed_at,
  created_at
FROM auth.users
WHERE email = 'camiloalegriabarra@gmail.com';

-- Verificar perfil en users
SELECT 
  id,
  email,
  full_name,
  role,
  is_active,
  created_at
FROM users
WHERE email = 'camiloalegriabarra@gmail.com';

-- Verificar configuración
SELECT 
  us.id,
  us.user_id,
  us.theme,
  us.language,
  u.email,
  u.full_name
FROM user_settings us
JOIN users u ON u.id = us.user_id
WHERE u.email = 'camiloalegriabarra@gmail.com';

-- ============================================
-- NOTAS IMPORTANTES
-- ============================================
-- 1. Este script crea el usuario completo en una sola ejecución
-- 2. El usuario podrá iniciar sesión inmediatamente con:
--    Email: camiloalegriabarra@gmail.com
--    Password: Antonito26$ (o la que hayas configurado)
-- 3. El usuario tiene rol 'admin'
-- 4. Si el usuario ya existe, el script fallará
-- ============================================
