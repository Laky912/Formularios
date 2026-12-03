# Formularios — Portal de candidaturas

## Funcionamiento solo con GitHub

La web está alojada en GitHub Pages. Para recibir candidaturas sin servicios externos, el botón de envío prepara una incidencia nueva en GitHub Issues con las respuestas del formulario. La persona solicitante debe iniciar sesión en GitHub y pulsar **Create issue** para registrar la candidatura.

**Aviso de privacidad:** en este modo las candidaturas son públicas. Cualquier persona puede leer los nombres, usuarios de Discord y respuestas. No se deben incluir contraseñas, datos de contacto privados ni información sensible. El formulario exige aceptar expresamente esta publicación antes de abrir GitHub.

## Formularios incluidos
- Helper
- Moderador
- Administrador
- Media
- Desarrollador

Las cinco convocatorias están activas por defecto en esta versión. Las preguntas y su disponibilidad se configuran en `app.js`.

## Revisar candidaturas
El botón «Panel de administración» abre la pestaña Issues del repositorio:
https://github.com/Laky912/Formularios/issues

Desde GitHub, el propietario puede leer, cerrar o borrar las incidencias. El modo GitHub-only no dispone de un panel privado propio ni de estados privados de aceptación/rechazo.

## Limitaciones
GitHub Pages es alojamiento estático. Sin un servidor externo o un token privado mantenido en un backend, una web pública no puede crear registros automáticamente en el repositorio ni mantener candidaturas privadas. Por eso el envío abre el formulario de creación de Issue y requiere confirmación manual de la persona solicitante.

El código antiguo de Cloudflare ya no se utiliza para recibir candidaturas en este modo.