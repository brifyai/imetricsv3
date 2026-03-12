-- ============================================
-- CORREGIR POLÍTICAS RLS PARA PERMITIR REGISTRO
-- ============================================
-- Este script agrega las políticas faltantes para permitir
-- que los usuarios se registren correctamente
-- ============================================

-- 1. Permitir que los usuarios autenticados creen su propio perfil
-- ============================================

DROP POLICY IF EXISTS "Users can insert their own profile" ON users;

CREATE POLICY "Users can insert their own profile"
  ON users FOR INSERT
  WITH CHECK (auth.uid() = id);

-- 2. Permitir que service_role (backend) cree perfiles
-- ============================================

DROP POLICY IF EXISTS "Service role can manage users" ON users;

CREATE POLICY "Service role can manage users"
  ON users FOR ALL
  USING (auth.jwt()->>'role' = 'service_role');

-- 3. Verificar que las políticas existentes estén correctas
-- ============================================

-- Política de lectura (ya existe, pero verificamos)
DROP POLICY IF EXISTS "Users can view their own profile" ON users;

CREATE POLICY "Users can view their own profile"
  ON users FOR SELECT
  USING (auth.uid() = id);

-- Política de actualización (ya existe, pero verificamos)
DROP POLICY IF EXISTS "Users can update their own profile" ON users;

CREATE POLICY "Users can update their own profile"
  ON users FOR UPDATE
  USING (auth.uid() = id);

-- ============================================
-- VERIFICACIÓN
-- ============================================

-- Ver todas las políticas de la tabla users
SELECT 
  schemaname,
  tablename,
  policyname,
  permissive,
  roles,
  cmd,
  qual,
  with_check
FROM pg_policies
WHERE tablename = 'users'
ORDER BY policyname;

-- ============================================
-- RESULTADO ESPERADO:
-- Deberías ver estas políticas:
-- 1. Users can view their own profile (SELECT)
-- 2. Users can insert their own profile (INSERT)
-- 3. Users can update their own profile (UPDATE)
-- 4. Service role can manage users (ALL)
-- ============================================
