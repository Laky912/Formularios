# Formularios — Portal de solicitudes

Portal de candidaturas para el equipo y colaboradores. La web está preparada para GitHub Pages y el backend está separado para que las solicitudes no queden expuestas públicamente.

## Qué incluye
- Convocatorias públicas: solo aparecen los formularios activos.
- Plantillas Helper, Moderador, Administrador, Media y Desarrollador, con 20 preguntas cada una y desactivadas inicialmente.
- Panel privado con acceso mediante contraseña.
- Gestión de formularios: crear, editar, activar y desactivar.
- Gestión de candidaturas: revisar respuestas, cambiar su estado y eliminarlas.
- No se solicita correo electrónico.

## Publicación de la web
El repositorio incluye un flujo de GitHub Actions en `.github/workflows/pages.yml` que publica el contenido de la rama `main` en GitHub Pages. La primera activación de Pages sigue dependiendo de los permisos de configuración del repositorio. Una vez habilitado Pages para usar GitHub Actions, las siguientes actualizaciones se publican automáticamente.

URL prevista: https://laky912.github.io/Formularios/

## Estado del backend
El frontend y el panel están preparados para conectarse a una API, pero el backend aún no está desplegado. Hasta que exista una URL real de API, los envíos no se almacenan y el panel no puede iniciar sesión. No introduzcas contraseñas ni datos reales en esta versión.

El backend preparado está en `cloudflare/worker.js` y utiliza Cloudflare Workers + KV. Para activarlo hace falta un servicio externo, un espacio KV y secretos privados. GitHub Pages no puede sustituir ese almacenamiento: es alojamiento estático y no debe recibir candidaturas privadas directamente.

## Seguridad
Las candidaturas contienen datos personales. No se deben guardar en repositorios públicos, Issues ni archivos del frontend. El backend debe validar los datos, limitar envíos y proteger el acceso administrativo. Configura una contraseña exclusiva y un secreto de firma aleatorio cuando se despliegue el servicio.

## Desarrollo
Abre `index.html` para revisar la interfaz. La URL de la API se configura en la constante `API_BASE` de `app.js` cuando el backend esté desplegado.
