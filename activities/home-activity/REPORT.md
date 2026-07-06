# Reporte - Home Activity 06

## 1. ¿Qué caso tomaste?

Una plataforma de pedidos donde:
- **Soporte**: necesita ver órdenes y pagos para ayudar a los clientes
- **Operaciones**: cambia el estado de los pedidos conforme avanzan
- **Sistema automatizado**: genera reportes y envía notificaciones

## 2. ¿Qué roles o permisos separarías?

- **support_readonly**: solo consulta orders y payments, nada más
- **orders_operator**: consulta + puede cambiar el estado, pero nada más
- **reporting_app**: consulta todo para reportes, sin permiso para escribir

## 3. ¿Qué riesgo operativo detectas?

- Conexiones sin límite: si el sistema abre muchas simultáneamente, se satura
- Reportes que consumen recursos: una query lenta de reporte podría frenar operaciones críticas
- Cambios no prevenidos: si no se cuida bien, alguien podría modificar datos que no debería
- Sin control: sin separación de accesos, es caótico rastrear quién hizo qué

## 4. ¿El pooling sería relevante? ¿Por qué?

**Sí, bastante.** Cuando la app maneja muchas solicitudes por hora:
- Cada solicitud abre una conexión sin pooling
- Rápido llegas al máximo permitido en el servidor (100-200 típicamente)
- Con pooling reutilizas conexiones, bajas el costo, aceleras respuestas
- El sistema aguanta más carga sin caerse

## 5. ¿Cómo te ayuda esto a preparar el checkpoint de Clase 08?

Vi que seguridad va más allá de "bloquear acceso":
- **Dar solo lo necesario**: cada rol obtiene exactamente lo que precisa, nada más
- **Dividir trabajo**: roles distintos para cada función
- **Administrar recursos inteligentemente**: pooling es seguridad operacional
- **Justificar cada decisión**: no es al azar, todo tiene razón

Para Clase 08, puedo expandir esto agregando cifrado de datos, logs de quién hace qué, y cómo responder si algo sale mal.
