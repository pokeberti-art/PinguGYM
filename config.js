/* PinguGym — configurazione Supabase
   Supabase > Project Settings > API: copia "Project URL" e la chiave "anon public".
   La chiave anon è fatta per stare nel browser: i dati sono protetti dalle regole (RLS) di supabase.sql. */
window.PINGU_CONFIG = {
  supabaseUrl: "INCOLLA_QUI_PROJECT_URL",
  supabaseAnonKey: "INCOLLA_QUI_ANON_KEY"
};
