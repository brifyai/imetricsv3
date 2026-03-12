-- ============================================
-- SOLUCIÓN TEMPORAL: Crear usuario para Google OAuth
-- ============================================
-- Como el registro por email no funciona, vamos a crear
-- un usuario que pueda iniciar sesión con Google OAuth
-- ============================================

-- Crear usuario con un UUID específico
-- Este UUID debe coincidir con el que Google OAuth asignará
INSERT INTO public.users (
  id,
  email,
  full_name,
  role,
  is_active,
  preferences,
  metadata,
  created_at,
  updated_at
) VALUES (
  gen_random_uuid(),
  'camiloalegriabarra@gmail.com',
  'Camilo Alegria',
  'admin',
  true,
  '{"theme": "light", "language": "es"}'::jsonb,
  '{"created_by": "manual_workaround", "auth_method": "google_oauth"}'::jsonb,
  NOW(),
  NOW()
)
ON CONFLICT (email) DO UPDATE SET
  updated_at = NOW();

-- Obtener el ID del usuario creado
DO $$
DECLARE
  user_record RECORD;
BEGIN
  SELECT id, email INTO user_record
  FROM public.users
  WHERE email = 'camiloalegriabarra@gmail.com';
  
  -- Crear configuración del usuario
  INSERT INTO public.user_settings (
    user_id,
    theme,
    language,
    timezone,
    email_notifications,
    default_date_range,
    custom_settings,
    created_at,
    updated_at
  ) VALUES (
    user_record.id,
    'light',
    'es',
    'America/Santiago',
    true,
    'last_7_days',
    '{}'::jsonb,
    NOW(),
    NOW()
  )
  ON CONFLICT (user_id) DO UPDATE SET
    updated_at = NOW();
  
  RAISE NOTICE '========================================';
  RAISE NOTICE '✅ Usuario creado exitosamente';
  RAISE NOTICE 'UUID: %', user_record.id;
  RAISE NOTICE 'Email: %', user_record.email;
  RAISE NOTICE '========================================';
  RAISE NOTICE '';
  RAISE NOTICE '📝 SIGUIENTE PASO:';
  RAISE NOTICE 'Usa el botón "Continuar con Google" en la app';
  RAISE NOTICE 'para iniciar sesión con: %', user_record.email;
  RAISE NOTICE '';
  RAISE NOTICE '⚠️ NOTA: El registro por email seguirá sin funcionar';
  RAISE NOTICE 'hasta que se arregle el servicio Auth de Supabase';
END $$;

-- Verificar
SELECT 
  u.id,
  u.email,
  u.full_name,
  u.role,
  us.theme,
  us.language
FROM public.users u
LEFT JOIN public.user_settings us ON us.user_id = u.id
WHERE u.email = 'camiloalegriabarra@gmail.com';
