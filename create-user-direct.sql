-- ============================================
-- CREAR USUARIO DIRECTAMENTE EN LA BASE DE DATOS
-- ============================================
-- Este script crea el usuario directamente sin usar Supabase Auth
-- Usar solo como solución temporal mientras se arregla el servicio Auth
-- ============================================

-- 1. Generar un UUID para el usuario
-- ============================================
DO $$
DECLARE
  new_user_id uuid := gen_random_uuid();
  user_email text := 'camiloalegriabarra@gmail.com';
  user_name text := 'Camilo Alegria';
BEGIN
  -- Mostrar el UUID generado
  RAISE NOTICE '========================================';
  RAISE NOTICE 'UUID generado: %', new_user_id;
  RAISE NOTICE '========================================';
  
  -- Crear perfil en tabla users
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
    new_user_id,
    user_email,
    user_name,
    'admin',
    true,
    '{"theme": "light", "language": "es"}'::jsonb,
    '{"created_by": "direct_sql", "note": "Created while Auth service was down"}'::jsonb,
    NOW(),
    NOW()
  );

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
    new_user_id,
    'light',
    'es',
    'America/Santiago',
    true,
    'last_7_days',
    '{}'::jsonb,
    NOW(),
    NOW()
  );

  RAISE NOTICE '✅ Usuario creado exitosamente';
  RAISE NOTICE 'Email: %', user_email;
  RAISE NOTICE 'Nombre: %', user_name;
  RAISE NOTICE 'Rol: admin';
  RAISE NOTICE '';
  RAISE NOTICE '⚠️ IMPORTANTE:';
  RAISE NOTICE 'Este usuario NO puede iniciar sesión hasta que se arregle el servicio Auth';
  RAISE NOTICE 'Necesitas crear el usuario en auth.users manualmente o arreglar el contenedor auth';
  RAISE NOTICE '';
  RAISE NOTICE 'Para crear en auth.users, necesitas acceso directo a PostgreSQL';
  RAISE NOTICE 'y ejecutar el script create-user-in-auth.sql con el UUID: %', new_user_id;

END $$;

-- ============================================
-- VERIFICACIÓN
-- ============================================

SELECT 
  id,
  email,
  full_name,
  role,
  is_active,
  created_at
FROM public.users
WHERE email = 'camiloalegriabarra@gmail.com';

SELECT 
  us.theme,
  us.language,
  us.timezone,
  u.email,
  u.full_name
FROM public.user_settings us
JOIN public.users u ON u.id = us.user_id
WHERE u.email = 'camiloalegriabarra@gmail.com';

-- ============================================
-- SIGUIENTE PASO:
-- Necesitas arreglar el servicio Auth de Supabase
-- Revisa los logs del contenedor auth:
-- docker logs imetricsv2_sbimetricsv3-auth-1 --tail 100
-- ============================================
