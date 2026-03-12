import { createClient } from '@supabase/supabase-js';

// DEMO MODE: Skip Supabase configuration
const isDemoMode = process.env.REACT_APP_DEMO_MODE === 'true';

let supabase;

if (isDemoMode) {
  console.log('🎭 DEMO MODE: Supabase deshabilitado');
  
  // Mock Supabase client for demo mode
  supabase = {
    auth: {
      getSession: async () => ({ data: { session: null }, error: null }),
      onAuthStateChange: () => ({ data: { subscription: { unsubscribe: () => {} } } }),
      signInWithPassword: async () => ({ data: null, error: new Error('Demo mode') }),
      signUp: async () => ({ data: null, error: new Error('Demo mode') }),
      signInWithOAuth: async () => ({ data: null, error: new Error('Demo mode') }),
      signOut: async () => ({ error: null }),
      resetPasswordForEmail: async () => ({ data: null, error: null }),
      updateUser: async () => ({ data: null, error: null })
    },
    from: () => ({
      select: () => ({ eq: () => ({ single: async () => ({ data: null, error: null }) }) }),
      insert: async () => ({ error: null }),
      update: () => ({ eq: async () => ({ error: null }) })
    })
  };
} else {
  // CREDENCIALES DIRECTAS - SOLUCIÓN DEFINITIVA
  const SUPABASE_URL = 'https://supabase.imetrics.cl';
  const SUPABASE_ANON_KEY = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyAgCiAgICAicm9sZSI6ICJhbm9uIiwKICAgICJpc3MiOiAic3VwYWJhc2UtZGVtbyIsCiAgICAiaWF0IjogMTY0MTc2OTIwMCwKICAgICJleHAiOiAxNzk5NTM1NjAwCn0.dc_X5iR_VP_qT0zsiyj_I_OZ2T9FtRU2BBNWN8Bu4GE';

  console.log('🚀 NUEVA CONFIGURACIÓN SUPABASE - SIN ERRORES');
  console.log('✅ URL:', SUPABASE_URL);
  console.log('✅ Key:', 'DEFINIDA (oculta por seguridad)');

  // Crear cliente directamente
  supabase = createClient(SUPABASE_URL, SUPABASE_ANON_KEY);

  console.log('✅ Cliente de Supabase creado exitosamente - NUEVA VERSIÓN');
}

export { supabase };