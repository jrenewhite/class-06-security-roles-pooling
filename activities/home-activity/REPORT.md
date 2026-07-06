# Reporte - Home Activity 06

## 1. ¿Qué caso tomaste?

**Taskhive**: plataforma de gestión de tareas colaborativas donde:
- **Miembros del equipo**: ven sus tareas asignadas, cambian estado, comentan
- **Administradores**: crean proyectos, asignan miembros, ven auditoría completa
- **Observadores**: solo ven tareas pero no pueden modificar
- **Sistema**: sincroniza datos, envía notificaciones, registra auditoría

## 2. ¿Qué roles o permisos separarías?

- **taskhive_viewer**: solo SELECT en tasks/projects/comments (ver lo asignado)
- **taskhive_member**: SELECT + UPDATE status en tasks, INSERT comentarios
- **taskhive_admin**: todo: proyectos, usuarios, asignaciones, logs de auditoría
- **taskhive_app**: SELECT todo + INSERT en audit_logs (sin DELETE)

## 3. ¿Qué riesgo operativo detectas?

- Si alguien obtiene credenciales admin, borra un proyecto completo sin rastro
- La app puede abrir una conexión por cada notificación pendiente: 1000+ usuarios × 10 notificaciones = 10k conexiones simultáneas
- Un member se equivoca de proyecto y cambia status de tareas que no debería
- Sin roles separados, imposible auditar quién hizo qué

## 4. ¿El pooling sería relevante? ¿Por qué?

**Sí, crítico.** Taskhive en hora pico tiene:
- 1000+ usuarios accediendo simultáneamente
- Cada uno abre múltiples conexiones (web, app móvil, notificaciones)
- Sin pooling: llegas a 10k+ conexiones → servidor colapsa
- Con pooling (pgbouncer): reutilizas ~50-100 conexiones para todos
- Resultado: sistema estable, latencia baja, menos costo de hardware

## 5. ¿Cómo te ayuda esto a preparar el checkpoint de Clase 08?

Entendí que seguridad operacional es:
- **Mínimo privilegio**: cada rol solo hace su trabajo, no más
- **Separación de responsabilidades**: viewers no pueden escribir, members no pueden administrar
- **Gestión de recursos**: pooling no es lujo, es necesidad operacional
- **Auditoría trazable**: roles separados = logs útiles para investigar problemas

Para Clase 08 puedo extender esto: encriptar datos sensibles de tareas, alertas si alguien intenta acceso anómalo, recuperación ante fallos de conexión.
