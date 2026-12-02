-- Ejecuta este archivo en Supabase > SQL Editor.
-- Las solicitudes y los formularios solo pueden ser leídos/gestionados por usuarios incluidos en admin_users.
create extension if not exists pgcrypto;

create table if not exists public.admin_users (
  user_id uuid primary key references auth.users(id) on delete cascade,
  created_at timestamptz not null default now()
);

create table if not exists public.forms (
  id text primary key,
  title text not null,
  category text not null default 'Staff',
  icon text not null default '✦',
  description text not null default '',
  questions jsonb not null default '[]'::jsonb,
  active boolean not null default false,
  created_at timestamptz not null default now()
);

create table if not exists public.applications (
  id uuid primary key default gen_random_uuid(),
  form_id text not null references public.forms(id),
  form_title text not null,
  applicant_name text not null,
  discord_user text not null,
  email text,
  answers jsonb not null default '[]'::jsonb,
  status text not null default 'pending' check (status in ('pending','accepted','rejected')),
  created_at timestamptz not null default now()
);

alter table public.admin_users enable row level security;
alter table public.forms enable row level security;
alter table public.applications enable row level security;

create or replace function public.is_forms_admin()
returns boolean language sql stable security definer
set search_path = '' as $$
  select exists (
    select 1 from public.admin_users
    where user_id = (select auth.uid())
  );
$$;

drop policy if exists "Public can view active forms" on public.forms;
create policy "Public can view active forms" on public.forms
for select to anon, authenticated using (active = true or public.is_forms_admin());

drop policy if exists "Admins manage forms" on public.forms;
create policy "Admins manage forms" on public.forms
for all to authenticated using (public.is_forms_admin())
with check (public.is_forms_admin());

drop policy if exists "Admins view admin list" on public.admin_users;
create policy "Admins view admin list" on public.admin_users
for select to authenticated using (public.is_forms_admin());

drop policy if exists "Public can submit applications to active forms" on public.applications;
create policy "Public can submit applications to active forms" on public.applications
for insert to anon, authenticated
with check (
  status = 'pending'
  and exists (select 1 from public.forms f where f.id = form_id and f.active = true)
);

drop policy if exists "Admins manage applications" on public.applications;
create policy "Admins manage applications" on public.applications
for all to authenticated using (public.is_forms_admin())
with check (public.is_forms_admin());

-- Tras crear tu usuario en Authentication > Users, sustituye el UUID y ejecuta:
-- insert into public.admin_users (user_id) values ('TU-UUID-DE-AUTH-USERS');

-- Plantillas iniciales (se pueden editar y activar desde el panel).
insert into public.forms (id,title,category,icon,description,questions,active) values
('helper','Helper','Staff','✦','Ayuda a los miembros, resuelve dudas y ofrece una primera atención a la comunidad.',["¿Cuál es tu nombre o nick en el servidor?","¿Qué edad tienes?","¿En qué zona horaria o país resides?","¿Cuánto tiempo llevas en nuestra comunidad?","¿Tienes experiencia previa como Helper?","¿Por qué quieres formar parte del equipo?","¿Qué cualidades aportarías al puesto?","¿Cuántas horas puedes dedicar a la semana?","¿En qué horarios sueles estar disponible?","¿Qué harías si un usuario pide ayuda y no conoces la respuesta?","¿Cómo actuarías ante una discusión entre dos usuarios?","¿Qué harías si un amigo incumple las normas?","¿Cómo responderías a un usuario que te habla de malas maneras?","¿Qué harías si detectas spam en varios canales?","¿Cuándo derivarías un caso a un Moderador?","¿Cómo mantendrías la calma en una situación complicada?","¿Conoces las normas y canales de la comunidad?","¿Cómo reaccionarías ante una crítica sobre tu trabajo?","¿Hay algo más que quieras contarnos?","¿Aceptas que tu candidatura sea revisada por la administración."]'::jsonb,false),
('moderador','Moderador','Staff','◈','Mantén el orden, aplica las normas y ayuda a que la comunidad sea un espacio seguro.',["¿Cuál es tu nombre o nick?","¿Qué edad tienes?","¿En qué país o zona horaria resides?","¿Cuánto tiempo llevas en la comunidad?","¿Qué experiencia tienes moderando comunidades?","¿Por qué quieres ser Moderador?","¿Qué entiendes por moderación imparcial?","¿Qué disponibilidad semanal tienes?","¿Qué harías ante una pelea que se está agravando?","¿Cómo investigarías un posible caso de acoso?","¿Qué medidas tomarías ante spam masivo?","¿Cómo actuarías si otro miembro del staff abusa de sus permisos?","¿Qué harías si el infractor es un amigo cercano?","¿Cómo documentarías una sanción?","¿Cuándo aplicarías una advertencia y cuándo una sanción mayor?","¿Cómo responderías a una apelación?","¿Qué harías si no estás seguro de una norma?","¿Cómo gestionarías varias incidencias a la vez?","¿Qué mejorarías de la moderación actual?","¿Aceptas mantener la confidencialidad del equipo?"]'::jsonb,false),
('administrador','Administrador','Staff','⬡','Coordina el equipo, gestiona incidencias y contribuye a la organización del servidor.',["¿Cuál es tu nombre o nick?","¿Qué edad tienes?","¿En qué zona horaria resides?","¿Cuánto tiempo llevas en la comunidad?","¿Qué experiencia tienes gestionando equipos?","¿Por qué quieres ser Administrador?","¿Cómo organizarías el trabajo del staff?","¿Qué disponibilidad real puedes ofrecer?","¿Cómo resolverías un conflicto entre miembros del equipo?","¿Cómo evaluarías el rendimiento de un Moderador?","¿Qué harías ante un abuso de autoridad?","¿Cómo gestionarías una queja grave?","¿Cómo priorizarías varias incidencias urgentes?","¿Qué cambios propondrías para mejorar la comunidad?","¿Cómo comunicarías una decisión impopular?","¿Cómo protegerías la información privada?","¿Qué harías si cometes un error como administrador?","¿Cómo formarías a nuevos miembros del equipo?","¿Qué objetivos propones para los próximos meses?","¿Por qué deberíamos confiarte esta responsabilidad?"]'::jsonb,false),
('media','Media','Media','◎','Presenta tu candidatura como creador de contenido, streamer, editor o colaborador.',["¿Cuál es tu nombre o nick?","¿Qué edad tienes?","¿Qué tipo de creador o profesional eres?","Enlaces a tus redes o portfolio.","¿Qué plataforma utilizas principalmente?","¿Cuánto tiempo llevas creando contenido?","¿Qué temática sueles publicar?","¿Qué frecuencia de publicación puedes mantener?","¿Qué audiencia o comunidad tienes actualmente?","¿Qué estadísticas puedes compartir?","¿Qué equipo y programas utilizas?","¿Qué relación tienes con nuestra comunidad?","¿Cómo representarías al servidor en tus publicaciones?","¿Qué ideas de contenido tienes para nosotros?","¿Has colaborado anteriormente con otros proyectos?","¿Qué tipo de colaboración buscas?","¿Qué puedes aportar a la comunidad?","¿Cómo gestionarías comentarios negativos?","¿Tienes disponibilidad para eventos o campañas?","Enlace a un ejemplo de tu mejor trabajo."]'::jsonb,false),
('desarrollador','Desarrollador','Staff','⌘','Comparte tus conocimientos técnicos y ayuda a desarrollar nuevas funciones.',["¿Cuál es tu nombre o nick?","¿Qué edad tienes?","¿Qué lenguajes y tecnologías dominas?","Enlaces a GitHub o portfolio.","¿Cuánto tiempo llevas programando?","¿Qué proyectos has desarrollado?","¿Tienes experiencia con bots de Discord?","¿Tienes experiencia con plugins o servidores de Minecraft?","¿Cómo organizas y documentas tu código?","¿Cómo pruebas los cambios antes de publicarlos?","¿Cómo investigarías un error difícil de reproducir?","¿Cómo gestionas versiones y copias de seguridad?","¿Qué disponibilidad semanal tienes?","¿Prefieres trabajar solo o en equipo?","¿Cómo reaccionas ante una revisión de código?","¿Qué harías si una actualización provoca un fallo?","¿Qué medidas tomas para proteger credenciales?","¿Qué proyecto te gustaría desarrollar aquí?","¿Qué puedes aportar técnicamente?","Comparte un fragmento o proyecto del que estés orgulloso."]'::jsonb,false)
on conflict (id) do nothing;
