-- ============================================
-- CREAR TRIGGER AUTOMÁTICO PARA NUEVOS USUARIOS
-- ============================================
-- Este trigger crea automáticamente el perfil del usuario
-- en la tabla 'users' cuando se registra en Supabase Auth
-- ============================================

-- 1. Crear función que se ejecuta cuando un usuario se registra
-- ============================================

CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS TRIGGER AS $$
BEGIN
  -- Insertar el perfil del usuario en la tabla users
  INSERT INTO public.users (
    id,
    email,
    full_name,
    avatar_url,
    role,
    is_active,
    created_at,
    updated_at
  ) VALUES (
    NEW.id,
    NEW.email,
    COALESCE(NEW.raw_user_meta_data->>'full_name', NEW.email),
    NEW.raw_user_meta_data->>'avatar_url',
    'user',
    true,
    NOW(),
    NOW()
  );

  -- Crear configuración inicial del usuario
  INSERT INTO public.user_settings (
    user_id,
    theme,
    language,
    timezone,
    email_notifications,
    default_date_range,
    created_at,
    updated_at
  ) VALUES (
    NEW.id,
    'light',
    'es',
    'America/Santiago',
    true,
    'last_7_days',
    NOW(),
    NOW()
  );

  RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- 2. Crear trigger en auth.users
-- ============================================

DROP TRIGGER IF EXISTS on_auth_user_created ON auth.users;

CREATE TRIGGER on_auth_user_created
  AFTER INSERT ON auth.users
  FOR EACH ROW
  EXECUTE FUNCTION public.handle_new_user();

-- ============================================
-- VERIFICACIÓN
-- ============================================

-- Ver la función creada
SELECT 
  routine_name,
  routine_type,
  routine_definition
FROM information_schema.routines
WHERE routine_name = 'handle_new_user'
  AND routine_schema = 'public';

-- Ver el trigger creado
SELECT 
  trigger_name,
  event_manipulation,
  event_object_table,
  action_statement
FROM information_schema.triggers
WHERE trigger_name = 'on_auth_user_created';

-- ============================================
-- ¡LISTO!
-- Ahora cuando un usuario se registre en Supabase Auth,
-- automáticamente se creará su perfil en la tabla users
-- y su configuración en user_settings
-- ============================================
