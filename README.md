# UniNote

App web (PWA) che unisce i backup `.jwlibrary` di JW Library provenienti da dispositivi diversi
(iPhone, Android, Windows) in un unico file, senza duplicati. Funziona nel browser, in locale:
i file non vengono inviati a nessun server.

## Dove sta cosa

| Cosa | Dove |
|---|---|
| **L'app (unico file da modificare)** | `app/index.html` |
| Configurazione pubblicazione Cloudflare | `wrangler.toml` (pubblica solo `app/`) |
| Redirect vecchio indirizzo | `redirect-uninote/` (worker `uninote` → `uninote-app`) |
| Vecchie versioni (solo sul PC, non su GitHub) | `versioni-precedenti/` |
| Marketing, video, strategia (solo sul PC) | `marketing/`, `Strategia_Marketing_UniNote.docx` |

## Online

- App: https://uninote-app.sintesiapp.workers.dev/  (worker Cloudflare `uninote-app`)
- Vecchio indirizzo `uninote.sintesiapp.workers.dev` → redirect 301 al nuovo
- Codice: https://github.com/SintesiApp/UniNote

## Regole di lavoro

1. Si modifica **solo** `app/index.html`. Non esistono altre copie dell'app.
2. A ogni modifica si aggiorna `APP_VERSION` e il changelog (clic sulla versione nell'app).
3. Prima di ogni commit: nessun backup `.jwlibrary` nella cartella (sono dati personali).
4. Prima di sovrascrivere una versione importante, copiarla in `versioni-precedenti/` con data.

## Versione attuale

v1.3.0 · 02/12/2026
