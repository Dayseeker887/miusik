# MIUSIK

App de música personal para iPhone, escrita en Swift y SwiftUI. Requiere iOS 27 o posterior.

## Fase 1

La app muestra «Fase 1 lista» en modo oscuro. XcodeGen genera el proyecto a partir de `project.yml`. El identificador inicial es `app.miusik.personal`.

El código y el workflow están guardados. Quedan pendientes la primera ejecución en GitHub Actions y la prueba en un iPhone.

1. Sube la carpeta del proyecto a la rama predeterminada de un repositorio de GitHub. Incluye `.github/workflows/build-ipa.yml`.
2. En GitHub, abre **Actions → Compilar IPA → Run workflow**. El runner `xcode-27` comprueba el SDK de iOS 27, compila para iPhone sin firma y valida que la app sea para iPhone físico (ARM64) con iOS 27.0 como mínimo antes de empaquetar `Payload/MIUSIK.app`.
3. Descarga el artefacto **MIUSIK-IPA** y extrae `MIUSIK.ipa` del ZIP.
4. Abre el IPA en Sideloadly para Windows y firma e instala la app con tu Apple ID. Activa el modo de desarrollador en el iPhone si se solicita.
5. Abre MIUSIK en un iPhone con iOS 27 o posterior y comprueba que aparece «Fase 1 lista» sobre un fondo oscuro. Ciérrala, activa el modo avión y vuelve a abrirla para comprobar que la pantalla se muestra sin conexión.

### Instalación por Wi-Fi

Si el iPhone ya está configurado para sincronizarse por Wi-Fi con ese PC, conecta ambos a la misma red y selecciona el iPhone en Sideloadly. Para configurar esa sincronización por primera vez, normalmente necesitas conectarlo por USB, desbloquearlo, pulsar **Confiar** y activar **Sincronizar con este iPhone vía Wi-Fi** en iTunes para Windows. Después puedes quitar el cable. La firma con un Apple ID gratuito dura siete días. [FAQ de Sideloadly](https://sideloadly.io/faq)

## Fases pendientes

Cada fase requiere confirmación antes de continuar.

- **Fase 2.** Interfaz con datos de ejemplo, siguiendo las capturas del proyecto. Biblioteca con playlists, artistas, álbumes, canciones y descargas. Vistas de álbum y reproductor con formato, calidad y cola. Búsqueda por texto y género. Mini reproductor y barra inferior con Inicio, Biblioteca y Buscar. Liquid Glass nativo con `glassEffect` y `GlassEffectContainer`. Modo oscuro con texto `#E3D9FC`, acento `#BF40FA`, azul `#4928C2`, morado `#5B2A62` y fondo `#040607`. Sin logos ni iconos de Apple Music.
- **Fase 3.** Importación desde Archivos de FLAC y ALAC con metadatos y portadas. Activar `UIFileSharingEnabled`. Reproducción mediante `AVAudioEngine` hasta 24 bits y 192 kHz, solicitando la frecuencia original y mostrando la frecuencia real de salida. Audio en segundo plano y controles en la pantalla bloqueada.
- **Fase 4.** Gapless, crossfade ajustable entre 0 y 12 segundos y ecualizador, con opción de desactivar cada función.

La siguiente fase queda pendiente de la confirmación de la prueba de la fase 1.
