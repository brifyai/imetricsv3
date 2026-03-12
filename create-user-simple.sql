-- ============================================
-- CREAR PERFIL DE USUARIO: Camilo Alegria
-- ============================================
-- PASO PREVIO OBLIGATORIO:
-- 1. Ve a Supabase Dashboard → Authentication → Users
-- 2. Haz clic en "Add user" → "Create new user"
-- 3. Ingresa:
--    Email: camiloalegriabarra@gmail.com
--    Password: Antonito26$
--    Auto Confirm User: ✓ MARCADO (importante)
-- 4. Haz clic en "Create user"
-- 5. COPIA EL UUID que aparece en la columna ID
-- 6. Reemplaza 'PEGA_AQUI_EL_UUID' abajo con ese UUID
-- ============================================

-- REEMPLAZA ESTE UUID CON EL QUE COPIASTE DEL DASHBOARD
DO $$
DECLARE
  user_uuid uuid := 'PEGA_AQUI_EL_UUID'::uuid;  -- ← REEMPLAZAR AQUÍ
  user_email text := 'camiloalegriabarra@gmail.com';
BEGIN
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
    user_uuid,
    user_email,
    'Camilo Alegria',
    'admin',
    true,
    '{"theme": "light", "language": "es"}'::jsonb,
    '{"created_by": "sql_script"}'::jsonb
  )
  ON CONFLICT (id) DO UPDATE SET
    full_name = EXCLUDED.full_name,
    role = EXCLUDED.role,
    updated_at = NOW();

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
    user_uuid,
    'light',
    'es',
    'America/Santiago',
    true,
    'last_7_days',
    '{}'::jsonb
  )
  ON CONFLICT (user_id) DO UPDATE SET
    updated_at = NOW();

  RAISE NOTICE '✅ Usuario creado exitosamente';
  RAISE NOTICE 'Email: %', user_email;
  RAISE NOTICE 'Rol: admin';

END $$;

-- ============================================
-- VERIFICACIÓN
-- ============================================

-- Ver el usuario creado
SELECT 
  id,
  email,
  full_name,
  role,
  is_active,
  created_at
FROM users
WHERE email = 'camiloalegriabarra@gmail.com';

-- Ver la configuración
SELECT 
  us.theme,
  us.language,
  us.timezone,
  u.email,
  u.full_name,
  u.role
FROM user_settings us
JOIN users u ON u.id = us.user_id
WHERE u.email = 'camiloalegriabarra@gmail.com';

-- ============================================
-- ¡LISTO! Ahora puedes iniciar sesión con:
-- Email: camiloalegriabarra@gmail.com
-- Password: Antonito26$
-- ============================================
