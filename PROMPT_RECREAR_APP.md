# 🚀 PROMPT COMPLETO PARA RECREAR iMETRICS - TV RADIO ANALYTICS

## 📋 DESCRIPCIÓN GENERAL

Crea una aplicación web React completa llamada "iMetrics" para análisis inteligente de impacto de spots de TV/Radio en métricas web usando Google Analytics 4 y análisis con IA.

## 🎯 FUNCIONALIDADES PRINCIPALES

### 1. AUTENTICACIÓN Y USUARIOS
- Sistema de autenticación con Supabase Auth
- Login con email/password
- Login con Google OAuth
- Registro de usuarios
- Recuperación de contraseña
- Gestión de perfil de usuario
- Roles: admin, user
- Protección de rutas privadas

### 2. INTEGRACIÓN GOOGLE ANALYTICS 4
- OAuth 2.0 con Google para acceso a GA4
- Listado de cuentas GA4 del usuario
- Selección de propiedades GA4
- Consulta de métricas en tiempo real:
  - Usuarios activos
  - Sesiones
  - Vistas de página
  - Eventos personalizados
- Filtrado por fechas y rangos horarios
- Cache de datos para optimización

### 3. ANÁLISIS DE SPOTS TV/RADIO

#### Carga de Datos
- Importación de archivos Excel/CSV con datos de spots
- Columnas requeridas: fecha_aparicion, hora_megatime
- Parseo inteligente de fechas (formatos DD/MM/YYYY, YYYY-MM-DD, números seriales Excel)
- Validación de datos y manejo de errores

#### Análisis de Impacto
- Análisis minuto a minuto del impacto de cada spot
- Comparación con períodos de control:
  - Día anterior (misma hora)
  - Semana anterior (mismo día/hora)
- Cálculo de porcentajes de cambio
- Detección automática de impacto significativo (>10%)
- Visualización de resultados en tablas interactivas

#### Análisis con IA (Groq/Gemini)
- Análisis individual de cada spot con insights personalizados
- Análisis batch de campañas completas
- Generación de recomendaciones estratégicas
- Resúmenes ejecutivos automáticos
- Detección de patrones y tendencias

### 4. ANÁLISIS DE FRASES RADIO
- Análisis de transcripciones de audio de radio
- Integración con YouTube API para obtener videos
- Transcripción automática con Google Gemini
- Análisis de sentimiento y temas
- Exportación de resultados

### 5. DASHBOARD Y VISUALIZACIONES

- Dashboard principal con métricas clave
- Gráficos interactivos con Chart.js y Recharts
- Tablas de datos con ordenamiento y filtrado
- Indicadores de rendimiento (KPIs)
- Comparativas temporales
- Exportación de gráficos como imágenes

### 6. EXPORTACIÓN DE DATOS
- Exportación a CSV
- Exportación a Excel con formato
- Generación de presentaciones PowerPoint automáticas con:
  - Gráficos de impacto
  - Tablas de resultados
  - Insights de IA
  - Diseño profesional adaptativo
- Descarga de reportes PDF

### 7. CONFIGURACIÓN Y AJUSTES
- Configuración de usuario (tema, idioma, zona horaria)
- Gestión de conexiones con GA4
- Configuración de APIs (Groq, Gemini, YouTube)
- Preferencias de análisis
- Gestión de cache

## 🛠️ STACK TECNOLÓGICO

### Frontend
- React 18.2.0
- React Router DOM 6.8.0 (navegación)
- Tailwind CSS 3.3.0 (estilos)
- Framer Motion 12.x (animaciones)
- Lucide React 0.294.0 (iconos)
- Chart.js 4.5.1 + React-Chartjs-2 (gráficos)
- Recharts 2.15.4 (gráficos avanzados)

- SweetAlert2 11.x (alertas)
- React Query 3.39.3 (gestión de estado servidor)
- Axios 1.13.2 (HTTP requests)
- ExcelJS 4.4.0 (manejo de Excel)
- PptxGenJS 3.12.0 (generación de PowerPoint)
- html2canvas 1.4.1 (capturas de pantalla)

### Backend/APIs
- Supabase 2.38.0 (autenticación y base de datos)
- Google Analytics Data API v1beta
- Google OAuth 2.0
- Groq AI API (modelo llama-3.1-8b-instant)
- Google Gemini API
- YouTube Data API v3
- Express.js 5.2.1 (servidor opcional)

### Herramientas
- Node.js 22.x
- npm 10.x
- React Scripts 5.0.1

## 📁 ESTRUCTURA DE PROYECTO

```
imetrics/
├── public/
│   ├── index.html
│   ├── manifest.json
│   ├── robots.txt
│   └── sitemap.xml
├── src/
│   ├── components/
│   │   ├── Auth/
│   │   │   ├── Login.js
│   │   │   ├── Register.js
│   │   │   ├── Landing.js
│   │   │   ├── Callback.js
│   │   │   └── AnalyticsDirectCallback.js
│   │   ├── Dashboard/
│   │   │   └── Dashboard.js
│   │   ├── Accounts/
│   │   │   └── Accounts.js

│   │   ├── Properties/
│   │   │   └── Properties.js
│   │   ├── Analytics/
│   │   │   └── Analytics.js
│   │   ├── SpotAnalysis/
│   │   │   └── SpotAnalysisMinuteByMinute.js
│   │   ├── FrasesRadio/
│   │   │   └── FrasesRadio.js
│   │   ├── Settings/
│   │   │   └── Settings.js
│   │   ├── Layout/
│   │   │   └── Layout.js
│   │   ├── Legal/
│   │   │   ├── PrivacyPolicy.js
│   │   │   ├── TermsOfService.js
│   │   │   └── CookiePolicy.js
│   │   └── UI/
│   │       ├── SimpleLoadingSpinner.js
│   │       ├── Button.js
│   │       ├── Card.js
│   │       └── Modal.js
│   ├── contexts/
│   │   ├── AuthContext.js
│   │   └── GoogleAnalyticsContext.js
│   ├── services/
│   │   ├── googleAnalyticsService.js
│   │   ├── aiAnalysisService.js
│   │   ├── groqAnalysisService.js
│   │   ├── spotAnalysisService.js
│   │   ├── minuteByMinuteAnalysisService.js
│   │   ├── pptxExportService.js
│   │   ├── youtubeService.js
│   │   └── userSettingsService.js
│   ├── config/
│   │   ├── supabase-new.js
│   │   └── oauthConfig.js
│   ├── utils/
│   │   ├── logger.js
│   │   ├── exportManager.js
│   │   └── swal.js
│   ├── hooks/
│   │   └── useDataIntegrity.js
│   ├── App.js
│   ├── index.js
│   └── index.css
├── .env.example
├── .env.local
├── package.json
├── tailwind.config.js
├── postcss.config.js
└── README.md
```


## 🗄️ ESQUEMA DE BASE DE DATOS (SUPABASE)

### Tabla: users
```sql
CREATE TABLE public.users (
  id UUID PRIMARY KEY REFERENCES auth.users(id),
  email TEXT UNIQUE NOT NULL,
  full_name TEXT,
  avatar_url TEXT,
  role TEXT DEFAULT 'user',
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);
```

### Tabla: user_settings
```sql
CREATE TABLE public.user_settings (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES public.users(id) ON DELETE CASCADE,
  theme TEXT DEFAULT 'light',
  language TEXT DEFAULT 'es',
  timezone TEXT DEFAULT 'America/Santiago',
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);
```

### Tabla: ga4_accounts
```sql
CREATE TABLE public.ga4_accounts (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES public.users(id) ON DELETE CASCADE,
  account_id TEXT NOT NULL,
  account_name TEXT NOT NULL,
  access_token TEXT,
  refresh_token TEXT,
  token_expiry TIMESTAMPTZ,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);
```

### Tabla: ga4_properties
```sql
CREATE TABLE public.ga4_properties (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  account_id UUID REFERENCES public.ga4_accounts(id) ON DELETE CASCADE,
  property_id TEXT NOT NULL,
  property_name TEXT NOT NULL,
  created_at TIMESTAMPTZ DEFAULT NOW()
);
```


### Tabla: analytics_cache
```sql
CREATE TABLE public.analytics_cache (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  property_id TEXT NOT NULL,
  query_hash TEXT NOT NULL,
  data JSONB NOT NULL,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  expires_at TIMESTAMPTZ NOT NULL,
  UNIQUE(property_id, query_hash)
);
```

## 🔐 VARIABLES DE ENTORNO

Crea archivo `.env.local`:

```env
# Supabase
REACT_APP_SUPABASE_URL=https://your-project.supabase.co
REACT_APP_SUPABASE_ANON_KEY=your-anon-key

# Google OAuth & Analytics
REACT_APP_GOOGLE_CLIENT_ID=your-google-client-id.apps.googleusercontent.com

# Groq AI
REACT_APP_GROQ_API_KEY=gsk_your-groq-api-key

# Google Gemini AI
REACT_APP_GEMINI_API_KEY=your-gemini-api-key

# YouTube Data API
REACT_APP_YOUTUBE_API_KEY=your-youtube-api-key

# Configuración
REACT_APP_ENVIRONMENT=development
REACT_APP_API_URL=http://localhost:3001
```

## 🎨 DISEÑO Y UX

### Paleta de Colores
- Primary: Púrpura (#8B5CF6)
- Secondary: Rosa (#EC4899)
- Background: Gradiente púrpura oscuro
- Text: Blanco/Gris claro
- Accent: Cyan (#06B6D4)

### Componentes UI
- Botones con estados hover/active/disabled
- Cards con sombras y bordes redondeados
- Inputs con validación visual
- Modales centrados con overlay
- Spinners de carga animados
- Toasts/Alertas con SweetAlert2
- Tablas responsivas con scroll
- Gráficos interactivos con tooltips


### Responsive Design
- Mobile-first approach
- Breakpoints: sm (640px), md (768px), lg (1024px), xl (1280px)
- Menú hamburguesa en móvil
- Tablas con scroll horizontal en móvil
- Gráficos adaptables

## 📝 FLUJOS DE USUARIO PRINCIPALES

### 1. Registro y Login
```
Usuario → Landing Page → Registro/Login → 
OAuth Google (opcional) → Dashboard
```

### 2. Conexión con Google Analytics
```
Dashboard → Conectar GA4 → OAuth Google → 
Seleccionar Cuenta → Seleccionar Propiedad → 
Guardar Conexión → Ver Métricas
```

### 3. Análisis de Spots
```
Dashboard → Análisis de Spots → 
Cargar Excel/CSV → Validar Datos → 
Seleccionar Propiedad GA4 → Ejecutar Análisis → 
Ver Resultados → Análisis IA (opcional) → 
Exportar Resultados (CSV/PPTX)
```

### 4. Análisis de Frases Radio
```
Dashboard → Frases Radio → 
Ingresar URL YouTube → Transcribir Audio → 
Analizar con IA → Ver Insights → 
Exportar Resultados
```

## 🔧 SERVICIOS CLAVE

### googleAnalyticsService.js
```javascript
class GoogleAnalyticsService {
  // OAuth y autenticación
  async authenticateWithGoogle()
  async refreshAccessToken()
  
  // Consultas de datos
  async getAccounts()
  async getProperties(accountId)
  async runReport(propertyId, dateRange, metrics, dimensions)
  
  // Métricas específicas
  async getActiveUsers(propertyId, startDate, endDate)
  async getSessions(propertyId, startDate, endDate)
  async getPageViews(propertyId, startDate, endDate)
  
  // Cache
  async getCachedData(queryHash)
  async setCachedData(queryHash, data, ttl)
}
```


### spotAnalysisService.js
```javascript
class SpotAnalysisService {
  // Parseo de archivos
  async parseExcelFile(file)
  async parseCSVFile(file)
  parseDateFromExcel(serialNumber)
  
  // Análisis de impacto
  async analyzeSpotImpact(spot, propertyId, gaService)
  async compareWithPreviousDay(spot, metrics)
  async compareWithPreviousWeek(spot, metrics)
  calculatePercentageChange(current, previous)
  
  // Análisis batch
  async analyzeBatch(spots, propertyId, gaService, onProgress)
  
  // Detección de impacto
  detectSignificantImpact(results, threshold = 10)
}
```

### aiAnalysisService.js
```javascript
class AIAnalysisService {
  // Análisis con Groq
  async analyzeSpotWithGroq(spotData, metrics)
  async analyzeCampaignWithGroq(campaignData)
  
  // Análisis con Gemini
  async analyzeWithGemini(data, prompt)
  async transcribeAudio(audioUrl)
  
  // Generación de insights
  generateInsights(analysisResults)
  generateRecommendations(patterns)
  generateExecutiveSummary(data)
}
```

### pptxExportService.js
```javascript
class PPTXExportService {
  // Generación de presentaciones
  async generatePresentation(data, options)
  createTitleSlide(pptx, title, subtitle)
  createChartSlide(pptx, chartData, title)
  createTableSlide(pptx, tableData, title)
  createInsightsSlide(pptx, insights)
  
  // Diseño adaptativo
  adaptLayoutToContent(content, slideSize)
  applyBrandingTheme(pptx)
}
```

## 🧩 CONTEXTOS REACT

### AuthContext
```javascript
const AuthContext = {
  user: Object,
  session: Object,
  loading: Boolean,
  signInWithEmail: Function,
  signUpWithEmail: Function,
  signInWithGoogle: Function,
  signOut: Function,
  resetPassword: Function,
  updatePassword: Function,
  getUserProfile: Function,
  updateUserProfile: Function
}
```


### GoogleAnalyticsContext
```javascript
const GoogleAnalyticsContext = {
  isAuthenticated: Boolean,
  accounts: Array,
  selectedAccount: Object,
  selectedProperty: Object,
  loading: Boolean,
  error: String,
  authenticateWithGoogle: Function,
  selectAccount: Function,
  selectProperty: Function,
  disconnect: Function,
  refreshData: Function
}
```

## 📊 COMPONENTES PRINCIPALES

### SpotAnalysisMinuteByMinute.js
- Carga de archivos Excel/CSV
- Tabla de spots con datos parseados
- Selector de propiedad GA4
- Botón de análisis con progreso
- Tabla de resultados con métricas
- Botones de análisis IA individual
- Botón de análisis IA general
- Exportación a CSV/PPTX
- Manejo de errores y validaciones

### Dashboard.js
- Resumen de métricas clave
- Gráficos de tendencias
- Accesos rápidos a funcionalidades
- Estado de conexiones GA4
- Últimos análisis realizados

### Accounts.js
- Listado de cuentas GA4 conectadas
- Botón de conexión nueva
- Gestión de tokens
- Desconexión de cuentas

### Properties.js
- Listado de propiedades de una cuenta
- Selección de propiedad activa
- Vista previa de métricas
- Configuración de propiedad

## 🎯 CARACTERÍSTICAS AVANZADAS

### 1. Análisis Minuto a Minuto
- Ventana de análisis: ±5 minutos del spot
- Granularidad: 1 minuto
- Métricas: usuarios activos, sesiones, vistas
- Comparación con períodos de control

### 2. Detección de Patrones
- Identificación de horarios de mayor impacto
- Análisis de días de la semana
- Correlación entre duración y impacto
- Tendencias temporales


### 3. Análisis Predictivo
- Predicción de impacto basado en histórico
- Recomendación de horarios óptimos
- Estimación de ROI
- Alertas de bajo rendimiento

### 4. Integración Multi-Canal
- TV + Radio + Web
- Análisis cross-channel
- Atribución multi-touch
- Sinergias entre canales

### 5. Reportes Automáticos
- Generación programada de reportes
- Envío por email
- Dashboards compartibles
- Alertas en tiempo real

## 🔒 SEGURIDAD

### Autenticación
- JWT tokens con Supabase
- Refresh tokens automáticos
- Session management
- CSRF protection

### Autorización
- Row Level Security (RLS) en Supabase
- Políticas por rol (admin/user)
- Validación de permisos en frontend y backend

### Datos Sensibles
- Encriptación de tokens OAuth
- No almacenar contraseñas en plain text
- HTTPS obligatorio en producción
- Sanitización de inputs

### APIs
- Rate limiting
- API keys en variables de entorno
- Validación de origen (CORS)
- Logs de auditoría

## 🚀 OPTIMIZACIONES

### Performance
- Code splitting con React.lazy
- Memoización con useMemo/useCallback
- Virtualización de listas largas
- Lazy loading de imágenes
- Service Workers para cache

### Cache
- Cache de consultas GA4 (5 minutos)
- Cache de resultados de análisis
- LocalStorage para preferencias
- SessionStorage para estado temporal


### Bundle Size
- Tree shaking
- Minificación en producción
- Compresión gzip
- CDN para assets estáticos

## 🧪 TESTING

### Unit Tests
- Servicios de análisis
- Utilidades de parseo
- Cálculos de métricas
- Validaciones

### Integration Tests
- Flujos de autenticación
- Consultas a GA4
- Análisis completo de spots
- Exportación de datos

### E2E Tests
- Registro y login
- Conexión con GA4
- Análisis de spots end-to-end
- Exportación de reportes

## 📦 INSTALACIÓN Y DEPLOYMENT

### Desarrollo Local
```bash
# Clonar repositorio
git clone https://github.com/tu-usuario/imetrics.git
cd imetrics

# Instalar dependencias
npm install

# Configurar variables de entorno
cp .env.example .env.local
# Editar .env.local con tus credenciales

# Iniciar desarrollo
npm start
```

### Build de Producción
```bash
# Crear build optimizado
npm run build

# El build estará en /build
```

### Deployment en Vercel/Netlify
```bash
# Vercel
vercel --prod

# Netlify
netlify deploy --prod
```

### Deployment en Servidor Propio
```bash
# Build
npm run build

# Servir con servidor estático
npm install -g serve
serve -s build -p 3000
```


## 🐛 MANEJO DE ERRORES

### Estrategia Global
- ErrorBoundary en nivel raíz
- Try-catch en operaciones async
- Logging centralizado
- Mensajes user-friendly

### Tipos de Errores
1. **Errores de Red**: Retry automático, mensaje de conexión
2. **Errores de Auth**: Redirect a login, refresh token
3. **Errores de API**: Mostrar mensaje específico, log detallado
4. **Errores de Validación**: Highlight de campos, mensajes inline
5. **Errores de Parseo**: Indicar línea/columna, sugerencias

### Logging
```javascript
// utils/logger.js
const logger = {
  info: (message, data) => console.log('[INFO]', message, data),
  warn: (message, data) => console.warn('[WARN]', message, data),
  error: (message, error) => console.error('[ERROR]', message, error),
  debug: (message, data) => console.debug('[DEBUG]', message, data)
}
```

## 📱 RESPONSIVE BREAKPOINTS

```javascript
// tailwind.config.js
module.exports = {
  theme: {
    screens: {
      'sm': '640px',   // Mobile landscape
      'md': '768px',   // Tablet
      'lg': '1024px',  // Desktop
      'xl': '1280px',  // Large desktop
      '2xl': '1536px'  // Extra large
    }
  }
}
```

## 🎨 TAILWIND CONFIG COMPLETO

```javascript
// tailwind.config.js
module.exports = {
  content: ['./src/**/*.{js,jsx,ts,tsx}'],
  theme: {
    extend: {
      colors: {
        primary: {
          50: '#faf5ff',
          500: '#8b5cf6',
          600: '#7c3aed',
          700: '#6d28d9'
        },
        secondary: {
          500: '#ec4899',
          600: '#db2777'
        }
      },
      fontFamily: {
        sans: ['Inter', 'system-ui', 'sans-serif']
      },
      animation: {
        'spin-slow': 'spin 3s linear infinite',
        'pulse-slow': 'pulse 3s cubic-bezier(0.4, 0, 0.6, 1) infinite'
      }
    }
  },
  plugins: []
}
```


## 🔄 FLUJO DE DATOS

```
Usuario → Componente React → Context/Hook → 
Service → API Externa → Response → 
Service (procesamiento) → Context → 
Componente (actualización) → UI
```

### Ejemplo: Análisis de Spot
```
1. Usuario carga Excel en SpotAnalysis.js
2. parseExcelFile() extrae datos
3. Usuario selecciona propiedad GA4
4. Click en "Analizar"
5. spotAnalysisService.analyzeBatch() inicia
6. Para cada spot:
   - googleAnalyticsService.runReport() consulta GA4
   - Calcula métricas de impacto
   - Compara con períodos control
7. Resultados se muestran en tabla
8. Usuario puede:
   - Ver análisis IA individual
   - Generar análisis IA general
   - Exportar a CSV/PPTX
```

## 📚 DOCUMENTACIÓN DE CÓDIGO

### Estándares
- JSDoc para funciones públicas
- Comentarios inline para lógica compleja
- README en cada carpeta de componentes
- Ejemplos de uso en servicios

### Ejemplo JSDoc
```javascript
/**
 * Analiza el impacto de un spot en las métricas web
 * @param {Object} spot - Datos del spot (fecha, hora)
 * @param {string} propertyId - ID de la propiedad GA4
 * @param {GoogleAnalyticsService} gaService - Instancia del servicio GA
 * @returns {Promise<Object>} Resultados del análisis con métricas
 * @throws {Error} Si faltan datos requeridos o falla la consulta
 */
async analyzeSpotImpact(spot, propertyId, gaService) {
  // Implementación
}
```

## 🎯 MÉTRICAS DE ÉXITO

### KPIs de la Aplicación
- Tiempo de carga < 3 segundos
- Tasa de error < 1%
- Uptime > 99.5%
- Satisfacción de usuario > 4.5/5

### KPIs de Análisis
- Precisión de detección de impacto > 90%
- Tiempo de análisis < 30 segundos por spot
- Tasa de éxito de exportación > 95%


## 🚨 CASOS EDGE A MANEJAR

### 1. Datos Faltantes
- Spots sin fecha/hora válida
- Propiedades GA4 sin datos
- Períodos de control sin métricas
- Solución: Validación previa, mensajes claros, skip con warning

### 2. Límites de API
- Rate limits de Google Analytics
- Cuotas de Groq/Gemini
- Solución: Queue de requests, retry con backoff, cache agresivo

### 3. Formatos de Fecha Diversos
- DD/MM/YYYY vs MM/DD/YYYY
- Números seriales de Excel
- Fechas con/sin hora
- Solución: Parser flexible, detección automática, validación

### 4. Sesiones Expiradas
- Tokens OAuth vencidos
- Sesión de Supabase expirada
- Solución: Refresh automático, redirect a login si falla

### 5. Archivos Grandes
- Excel con miles de spots
- Análisis que toma minutos
- Solución: Procesamiento por lotes, progress bar, cancelación

## 🔮 ROADMAP FUTURO

### Fase 1 (MVP) ✅
- Autenticación básica
- Conexión con GA4
- Análisis de spots
- Exportación CSV

### Fase 2 (Actual)
- Análisis con IA
- Exportación PPTX
- Dashboard mejorado
- Análisis de frases radio

### Fase 3 (Próximo)
- Análisis predictivo con ML
- Alertas en tiempo real
- Integración con más plataformas
- API pública

### Fase 4 (Futuro)
- Mobile app
- Análisis de video
- Reconocimiento de voz
- Blockchain para auditoría

## 💡 TIPS DE IMPLEMENTACIÓN

### 1. Empezar Simple
- Implementa MVP primero
- Agrega features incrementalmente
- Testea cada feature antes de continuar

### 2. Reutilizar Componentes
- Crea biblioteca de UI components
- Usa composition sobre inheritance
- Mantén componentes pequeños y enfocados

### 3. Optimizar Después
- Primero haz que funcione
- Luego haz que sea rápido
- Mide antes de optimizar


### 4. Documentar Decisiones
- Comenta el "por qué", no el "qué"
- Documenta trade-offs
- Mantén changelog actualizado

### 5. Manejar Errores Gracefully
- Nunca dejes al usuario sin feedback
- Proporciona acciones de recuperación
- Log todo para debugging

## 🎓 RECURSOS Y REFERENCIAS

### Documentación Oficial
- [React Docs](https://react.dev)
- [Tailwind CSS](https://tailwindcss.com)
- [Supabase Docs](https://supabase.com/docs)
- [Google Analytics Data API](https://developers.google.com/analytics/devguides/reporting/data/v1)
- [Groq API](https://console.groq.com/docs)

### Tutoriales Recomendados
- React + Supabase Auth
- Google OAuth 2.0 Flow
- Chart.js con React
- Excel parsing en JavaScript

### Librerías Útiles
- `date-fns` para manejo de fechas
- `zod` para validación de schemas
- `react-hook-form` para formularios
- `tanstack/react-table` para tablas avanzadas

## ✅ CHECKLIST DE IMPLEMENTACIÓN

### Setup Inicial
- [ ] Crear proyecto React con CRA
- [ ] Instalar dependencias
- [ ] Configurar Tailwind CSS
- [ ] Configurar variables de entorno
- [ ] Crear estructura de carpetas

### Autenticación
- [ ] Configurar Supabase
- [ ] Implementar AuthContext
- [ ] Crear componentes Login/Register
- [ ] Implementar OAuth con Google
- [ ] Proteger rutas privadas

### Google Analytics
- [ ] Configurar Google Cloud Console
- [ ] Implementar OAuth flow
- [ ] Crear GoogleAnalyticsService
- [ ] Implementar GoogleAnalyticsContext
- [ ] Crear componentes Accounts/Properties

### Análisis de Spots
- [ ] Implementar parseo de Excel/CSV
- [ ] Crear spotAnalysisService
- [ ] Implementar análisis minuto a minuto
- [ ] Crear componente SpotAnalysis
- [ ] Agregar visualizaciones

### IA y Exportación
- [ ] Integrar Groq API
- [ ] Implementar aiAnalysisService
- [ ] Crear pptxExportService
- [ ] Agregar exportación CSV
- [ ] Implementar análisis batch

### Testing y Deploy
- [ ] Escribir tests unitarios
- [ ] Escribir tests de integración
- [ ] Optimizar bundle
- [ ] Configurar CI/CD
- [ ] Deploy a producción

## 🎉 CONCLUSIÓN

Este prompt proporciona una guía completa para recrear iMetrics desde cero. La aplicación combina análisis de datos, IA y visualizaciones para ayudar a empresas a medir el impacto de su publicidad en TV/Radio.

**Características clave:**
- ✅ Autenticación robusta con Supabase
- ✅ Integración completa con Google Analytics 4
- ✅ Análisis inteligente con IA (Groq/Gemini)
- ✅ Exportación profesional (CSV/PPTX)
- ✅ UI moderna y responsive
- ✅ Arquitectura escalable

**Tiempo estimado de desarrollo:**
- MVP básico: 2-3 semanas
- Versión completa: 6-8 semanas
- Con equipo de 2-3 desarrolladores

¡Buena suerte con la implementación! 🚀
