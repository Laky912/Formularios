# Formularios — Portal de solicitudes

Web de convocatorias para Staff y Media, preparada para GitHub Pages y Supabase.

## Incluye
- Portal público que muestra únicamente convocatorias activas.
- Plantillas iniciales: Helper, Moderador, Administrador, Media y Desarrollador (20 preguntas cada una).
- Formularios personalizados desde el panel de administración.
- Activación y desactivación de convocatorias.
- Envío y revisión privada de solicitudes, con estados pendiente, aceptada y rechazada.
- Políticas RLS para que solo las cuentas autorizadas administren y lean las solicitudes.

## 1. Crear la base de datos
1. Crea un proyecto en [Supabase](https://supabase.com/).
2. Abre **SQL Editor**.
3. Copia y ejecuta el contenido completo de `supabase-schema.sql`.
4. En **Authentication > Users**, crea tu usuario administrador.
5. Copia el UUID de ese usuario y ejecuta en SQL Editor:
   ```sql
   insert into public.admin_users (user_id) values ('TU-UUID');
   ```

## 2. Conectar la web
En Supabase, entra en **Project Settings > API** (o Connect) y copia la URL del proyecto y la clave pública anon/publishable. En `app.js`, rellena:
```js
const SUPABASE_URL = "https://TU-PROYECTO.supabase.co";
const SUPABASE_ANON_KEY = "TU-CLAVE-PUBLICA";
```
La clave pública está diseñada para estar en el navegador; la seguridad depende de las políticas RLS. **Nunca introduzcas la clave `service_role` en GitHub ni en el código de la web.**

## 3. Activar GitHub Pages
1. En GitHub abre **Settings > Pages**.
2. En **Build and deployment**, selecciona **Deploy from a branch**.
3. Elige la rama `main` y la carpeta `/(root)`.
4. Pulsa **Save** y espera a que termine el despliegue.

La web se publicará en `https://laky912.github.io/Formularios/` cuando Pages esté activado.

## Seguridad y funcionamiento
GitHub Pages solo aloja el frontend estático; Supabase gestiona autenticación, base de datos y permisos. Las solicitudes no se guardan en GitHub ni en el navegador. El panel exige iniciar sesión y que el UUID del usuario esté en `admin_users`. Los formularios se muestran públicamente solo cuando están activos.

## Desarrollo
Abre `index.html` para revisar la interfaz. Para probar envíos y administración reales, configura primero Supabase siguiendo los pasos anteriores.
