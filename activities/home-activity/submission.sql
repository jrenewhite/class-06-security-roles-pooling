-- Caso: Taskhive - plataforma de gestión de tareas colaborativas

-- Roles propuestos:
CREATE ROLE taskhive_viewer;      -- solo lee tareas y comentarios
CREATE ROLE taskhive_member;      -- ejecuta tareas: cambiar estado, agregar comentarios
CREATE ROLE taskhive_admin;       -- crea proyectos, asigna miembros, ve reportes
CREATE ROLE taskhive_app;         -- aplicación: sincroniza, notificaciones, auditoría

-- Permisos separados:
-- taskhive_viewer: SELECT en tasks, projects, comments (solo datos asignados)
-- taskhive_member: SELECT + UPDATE status en tasks, INSERT en comments
-- taskhive_admin: FULL permisos en projects, users, assignments, view audit logs
-- taskhive_app: SELECT all + INSERT en audit_logs, UPDATE notification_status

-- Riesgo operativo detectado:
-- si todos los miembros abrieran sesion con admin_role, alguien podria eliminar proyectos
-- si la app abre conexion por cada notificacion pendiente, saturaria el pool

-- Pooling relevancia:
-- taskhive puede tener 1000+ usuarios activos/hora en horario pico
-- sin pooling: 1000+ conexiones simultaneas = crash
-- con pooling: reutilizar ~50-100 conexiones para todos

-- Decision prioritaria:
-- separar roles primero (facil, rapido), luego configurar pgbouncer con limites por rol
