# Formularios — Portal de solicitudes

Portal público con panel privado. GitHub Pages aloja la web y Cloudflare Workers + KV recibe y almacena las candidaturas. No utiliza Supabase, correo electrónico ni una base de datos SQL.

## Incluye
- Convocatorias públicas: solo se muestran los formularios activos.
- Plantillas iniciales Helper, Moderador, Administrador, Media y Desarrollador, con 20 preguntas cada una y desactivadas inicialmente.
- Panel privado con contraseña, gestión de formularios y candidaturas.
- Revisión de respuestas, cambio de estado y borrado de solicitudes.
- Las candidaturas se guardan en Cloudflare KV y no existe una ruta pública para consultarlas.

## Configuración de Cloudflare
1. Crea una cuenta en https://dash.cloudflare.com/.
2. En Workers & Pages > KV, crea un namespace llamado FORMULARIOS.
3. Crea un Worker llamado formularios-privado y pega el archivo cloudflare/worker.js en su editor.
4. En Settings > Bindings, añade una binding KV: variable STORAGE, namespace FORMULARIOS.
5. En Settings > Variables and Secrets, añade los secretos ADMIN_PASSWORD (contraseña larga y exclusiva) y AUTH_SECRET (cadena aleatoria de al menos 32 caracteres).
6. Añade la variable ALLOWED_ORIGIN con el origen exacto https://laky912.github.io.
7. Despliega el Worker y copia su URL.

En app.js sustituye la URL de API_BASE por la URL real del Worker. No introduzcas contraseñas ni secretos en app.js.

## Publicar GitHub Pages
En GitHub abre Settings > Pages, selecciona Deploy from a branch, rama main y carpeta /(root). La URL prevista será https://laky912.github.io/Formularios/ cuando Pages esté activado.

## Seguridad y límites
La contraseña y el secreto de firma solo se guardan en Cloudflare. Las sesiones duran 12 horas. La API pública solo devuelve formularios activos; las candidaturas requieren una sesión firmada. Hay un límite básico de cinco envíos por minuto y dirección IP. KV es almacenamiento clave-valor, no una base de datos SQL, y está sujeto a límites del plan de Cloudflare. Protege tu cuenta y elimina los datos personales cuando ya no los necesites.

## Desarrollo
Abre index.html para revisar la interfaz. Para probar envíos y el panel necesitas desplegar el Worker y configurar API_BASE.
