# PinguGym by DragonDav30 — pubblicazione con GitHub + Vercel + Supabase

App statica (nessuna build): `index.html` + `config.js` + icone. Accesso con email e password tramite Supabase, dati sincronizzati tra iPhone e PC.

## Contenuto della cartella

| File | A cosa serve |
|---|---|
| `index.html` | L'app completa |
| `config.js` | **Da compilare**: URL e chiave anon di Supabase |
| `supabase.sql` | Crea la tabella `pingugym_docs` e le regole di sicurezza |
| `manifest.json`, `icons/` | Icona e nome quando la salvi nella schermata Home |
| `vercel.json` | Impostazioni di Vercel (niente da toccare) |

---

## 1. Supabase (database e login)

Puoi usare **lo stesso progetto di DragonGym** (la tabella è separata, nessun conflitto) oppure crearne uno nuovo su supabase.com.

1. **SQL Editor → New query** → incolla tutto `supabase.sql` → **Run**. Deve dire *Success*.
2. **Project Settings → API** → copia **Project URL** e la chiave **anon public**.
3. Apri `config.js` e incollali al posto di `INCOLLA_QUI_PROJECT_URL` e `INCOLLA_QUI_ANON_KEY` (tra le virgolette).
4. **Authentication → Sign In / Providers → Email**: deve essere attivo.
   - Se lasci attiva **Confirm email**, a ogni nuova registrazione arriva una mail con il link di conferma.
   - Se la disattivi, si entra subito dopo la registrazione.

> La chiave *anon* può stare nel codice pubblico: ogni persona legge e scrive solo i propri dati grazie alle regole RLS. Non usare mai la chiave *service_role*.

## 2. GitHub

1. Su github.com → **New repository** → nome `pingugym` → *Public* o *Private*, va bene uguale → **Create**.
2. Nella pagina del repository: **Add file → Upload files**.
3. Trascina **il contenuto** della cartella (non la cartella stessa): `index.html`, `config.js`, `manifest.json`, `vercel.json`, `supabase.sql`, `LEGGIMI.md` e la cartella `icons`.
4. **Commit changes**.

## 3. Vercel

1. vercel.com → **Add New… → Project** → importa il repository `pingugym`.
2. Framework Preset: **Other**. Build Command e Output Directory: lasciali vuoti.
3. **Deploy**. Dopo circa 30 secondi hai l'indirizzo, tipo `https://pingugym.vercel.app`.

## 4. Collega Vercel a Supabase (per i link nelle email)

Supabase → **Authentication → URL Configuration**:
- **Site URL**: l'indirizzo Vercel (es. `https://pingugym.vercel.app`)
- **Redirect URLs**: aggiungi lo stesso indirizzo

Senza questo passaggio i link di conferma e di reset password porterebbero su `localhost`.

## 5. Primo accesso di Erika

1. Apre l'indirizzo Vercel da Safari sull'iPhone → **Registrati** → email e password.
2. Se è attiva la conferma email, apre il link ricevuto e poi accede.
3. Inserisce i suoi dati (nome, età, altezza, peso, obiettivo): la dieta si calcola da sola.
4. **Condividi → Aggiungi alla schermata Home**: compare l'icona del pinguino e l'app si apre a tutto schermo.

Dal PC basta aprire lo stesso indirizzo ed entrare con la stessa email: ritrova tutto.

## Aggiornamenti futuri

Su GitHub apri il file da cambiare → matita (Edit) oppure *Upload files* sostituendolo → **Commit**. Vercel ripubblica da solo in pochi secondi.

## Problemi comuni

- **"Configurazione mancante"** → `config.js` non è compilato o le virgolette sono sparite.
- **"Email o password errate"** subito dopo la registrazione → manca ancora la conferma via email.
- **Il pallino in alto vicino al nome è arancione** → i dati sono salvati sul telefono ma non ancora nel cloud: di solito manca lo script `supabase.sql` o la connessione. Appena torna, si sincronizza da solo.
