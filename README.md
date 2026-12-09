# FUTGROWTH

App de entrenamiento en gimnasio para futbolistas: mejora física y prevención de recaídas en lesiones.
Trabajo de la asignatura de Tecnología (CCAFyD).

## Contenido

- `public/index.html`: la app (se abre en el navegador, no necesita instalación). Es la página que publica Cloudflare. Guarda todos los datos en Supabase (proyecto `futgrowth`).
- `supabase/migrations/`: las tablas y permisos de la base de datos de Supabase, en el orden en que se aplicaron.
- `wrangler.jsonc`: configuración de Cloudflare; indica que se publique solo la carpeta `public`.
- `modelo/FUTGROWTH_SIMPLIFICADO.json`: modelo entidad-correspondencia de la app (entidades, correspondencias, cardinalidades y participación). La primera línea es el nombre del modelo y el resto es el JSON.


## Cómo se publica un cambio

1. Se cambia el código en una rama y se fusiona en `main` (GitHub).
2. Cloudflare publica `main` automáticamente en https://futgrowth.miguelgonzalodavid.workers.dev (no hace falta pulsar Redeploy).
3. Si el cambio toca la base de datos, se aplica en Supabase y se guarda aquí en `supabase/migrations/`.
