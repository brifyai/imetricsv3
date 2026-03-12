-- ============================================
-- VERIFICAR CONFIGURACIÓN DE SUPABASE
-- ============================================

-- 1. Verificar esquemas disponibles
-- ============================================
SELECT schema_name 
FROM information_schema.schemata 
ORDER BY schema_name;

-- 2. Verificar si existe el esquema auth
-- ============================================
SELECT EXISTS (
  SELECT 1 
  FROM information_schema.schemata 
  WHERE schema_name = 'auth'
) AS auth_schema_exists;

-- 3. Verificar extensiones instaladas
-- ============================================
SELECT 
  extname AS extension_name,
  extversion AS version
FROM pg_extension
ORDER BY extname;

-- 4. Verificar tablas en esquema public
-- ============================================
SELECT 
  table_name,
  table_type
FROM information_schema.tables 
WHERE table_schema = 'public'
ORDER BY table_name;

-- 5. Verificar políticas RLS en tabla users
-- ============================================
SELECT 
  schemaname,
  tablename,
  policyname,
  cmd
FROM pg_policies
WHERE tablename = 'users'
ORDER BY policyname;

-- ============================================
-- RESULTADO ESPERADO:
-- - Debe existir el esquema 'auth'
-- - Debe existir la extensión 'uuid-ossp'
-- - Deben existir las tablas: users, user_settings, etc.
-- - Deben existir las políticas RLS
-- ============================================
