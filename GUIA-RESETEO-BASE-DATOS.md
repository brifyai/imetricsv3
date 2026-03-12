# 🔄 Guía Completa: Reseteo de Base de Datos desde Easypanel

## ⚠️ PROBLEMA ACTUAL

La base de datos PostgreSQL tiene datos corruptos/incompletos. El error principal es:
```
ERROR: relation "auth.users" does not exist
```

Esto significa que Supabase NO se inicializó correctamente. La única solución es **eliminar el volumen de PostgreSQL** para forzar una inicialización limpia.

---

## 🎯 SOLUCIÓN: Eliminar Volumen desde Easypanel

### Paso 1: Detener el Servicio

1. Abre Easypanel: https://easypanel.io
2. Ve a tu proyecto `sbimetricsv3`
3. Haz clic en el servicio de Supabase
4. Haz clic en **Stop** o **Pause** para detener todos los contenedores

### Paso 2: Eliminar el Volumen de PostgreSQL

**Opción A: Desde la Interfaz de Easypanel**

1. En tu servicio `sbimetricsv3`, busca la sección **Volumes** o **Storage** o **Mounts**
2. Busca el volumen que apunta a `/var/lib/postgresql/data`
3. Haz clic en el botón de eliminar (🗑️) o **Delete**
4. Confirma la eliminación

**Opción B: Desde Docker (si tienes acceso SSH)**

Si Easypanel te da acceso a terminal/SSH:

```bash
# Ver todos los volúmenes
docker volume ls

# Buscar el volumen de postgres (algo como: sbimetricsv3_db_data o similar)
docker volume ls | grep postgres

# Eliminar el volumen (reemplaza con el nombre real)
docker volume rm sbimetricsv3_db_data
```

### Paso 3: Reiniciar el Servicio

1. En Easypanel, haz clic en **Start** o **Deploy** para reiniciar el servicio
2. **ESPERA 2-3 MINUTOS** - PostgreSQL necesita tiempo para:
   - Crear el volumen nuevo
   - Inicializar la base de datos
   - Ejecutar todos los scripts de Supabase
   - Crear el esquema `auth` completo

### Paso 4: Verificar que Supabase se Inicializó

1. Ve a los **Logs** del contenedor `db` (PostgreSQL)
2. Busca este mensaje:
   ```
   PostgreSQL init process complete; ready for start up
   ```
3. Si ves `Database directory appears to contain a database; Skipping initialization` → **MALO**, el volumen no se eliminó correctamente

---

## 📋 Paso 5: Crear las Tablas Públicas

### 5.1 Acceder al SQL Editor

**Opción A: Desde Supabase Studio (Recomendado)**

1. Ve a: https://supabase.imetrics.cl
2. Inicia sesión con las credenciales del Dashboard
3. En el menú lateral, haz clic en **SQL Editor**
4. Haz clic en **New query**

**Opción B: Desde Easypanel (si tiene SQL Editor)**

1. En Easypanel, busca una opción de **Database** o **SQL**
2. Conéctate a la base de datos PostgreSQL

### 5.2 Ejecutar Script de Tablas Públicas

1. Abre el archivo `database-reset-complete.sql` en tu editor
2. Copia **TODO** el contenido del archivo
3. Pégalo en el SQL Editor
4. Haz clic en **Run** o **Execute**
5. Espera a que termine (10-30 segundos)

### 5.3 Verificar que se Crearon las Tablas

Ejecuta este query para verificar:

```sql
SELECT table_name 
FROM information_schema.tables 
WHERE table_schema = 'public'
ORDER BY table_name;
```

Deberías ver estas tablas:
- ✅ `analytics_cache`
- ✅ `ga4_accounts`
- ✅ `ga4_properties`
- ✅ `user_settings`
- ✅ `users`

---

## 👤 Paso 6: Crear Usuario Camilo Alegria

### 6.1 Crear Usuario en Supabase Auth

**IMPORTANTE**: Ahora que la base de datos está limpia, el esquema `auth.users` existe correctamente.

1. Ve a Supabase Studio: https://supabase.imetrics.cl
2. En el menú lateral, ve a **Authentication** → **Users**
3. Haz clic en **Add user** → **Create new user**
4. Completa el formulario:
   - **Email**: `camiloalegriabarra@gmail.com`
   - **Password**: `Antonito26$`
   - **Auto Confirm User**: ✅ **MARCADO** (muy importante)
5. Haz clic en **Create user**
6. El usuario se creará automáticamente con un UUID

### 6.2 Crear Perfil en la Tabla Public.users

1. Ve a **SQL Editor** en Supabase Studio
2. Ejecuta este query para obtener el UUID del usuario:

```sql
SELECT id, email FROM auth.users WHERE email = 'camiloalegriabarra@gmail.com';
```

3. Copia el UUID que aparece
4. Ejecuta este query (reemplaza `TU_UUID_AQUI` con el UUID real):

```sql
-- Crear perfil del usuario
INSERT INTO public.users (
  id,
  email,
  full_name,
  role,
  is_active
) VALUES (
  'TU_UUID_AQUI'::uuid,
  'camiloalegriabarra@gmail.com',
  'Camilo Alegria',
  'admin',
  true
)
ON CONFLICT (id) DO UPDATE SET
  email = EXCLUDED.email,
  full_name = EXCLUDED.full_name,
  updated_at = NOW();

-- Crear configuración del usuario
INSERT INTO public.user_settings (
  user_id,
  theme,
  language,
  timezone
) VALUES (
  'TU_UUID_AQUI'::uuid,
  'light',
  'es',
  'America/Santiago'
)
ON CONFLICT (user_id) DO UPDATE SET
  theme = EXCLUDED.theme,
  language = EXCLUDED.language,
  updated_at = NOW();
```

---

## ✅ Paso 7: Verificación Final

### 7.1 Verificar Usuario

Ejecuta este query:

```sql
SELECT 
  u.id,
  u.email,
  u.full_name,
  u.role,
  u.is_active,
  u.created_at,
  us.theme,
  us.language
FROM users u
LEFT JOIN user_settings us ON us.user_id = u.id
WHERE u.email = 'camiloalegriabarra@gmail.com';
```

Deberías ver:
- ✅ Email: camiloalegriabarra@gmail.com
- ✅ Full name: Camilo Alegria
- ✅ Role: admin
- ✅ Is active: true
- ✅ Theme: light
- ✅ Language: es

### 7.2 Probar Inicio de Sesión

1. Ve a tu aplicación: https://imetrics.cl
2. Haz clic en **Iniciar Sesión**
3. Ingresa:
   - **Email**: `camiloalegriabarra@gmail.com`
   - **Password**: `Antonito26$`
4. Deberías poder iniciar sesión correctamente

---

## 🔧 Solución de Problemas

### Error: "Database error finding user"
- El volumen NO se eliminó correctamente
- Repite los pasos 1-4 para eliminar el volumen

### Error: "User not found"
- Verifica que el usuario fue creado en **Authentication** → **Users**
- Verifica que marcaste **Auto Confirm User**

### Error: "Invalid UUID"
- Asegúrate de copiar el UUID completo del usuario
- El formato debe ser: `'xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx'::uuid`

### No puedo acceder a Supabase Studio
- Verifica las credenciales del Dashboard en `.env.production`
- Usuario: `DASHBOARD_USERNAME`
- Password: `DASHBOARD_PASSWORD`

---

## 📊 Resumen de Pasos

1. ✅ Detener servicio en Easypanel
2. ✅ Eliminar volumen de PostgreSQL
3. ✅ Reiniciar servicio y esperar 2-3 minutos
4. ✅ Verificar logs de inicialización
5. ✅ Ejecutar `database-reset-complete.sql`
6. ✅ Crear usuario en Supabase Auth
7. ✅ Crear perfil en public.users
8. ✅ Probar inicio de sesión

---

**¿Necesitas ayuda?** Revisa los logs de Supabase o contacta al equipo de desarrollo.
