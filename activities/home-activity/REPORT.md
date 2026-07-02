# Reporte - Home Activity 06

## 1. ¿Qué caso tomaste?
Tomé el caso de un **sistema de pedidos** que requiere consultas de lectura para el equipo de soporte técnico y actualizaciones operativas de estados para el equipo de pedidos.

## 2. ¿Qué roles o permisos separarías?
Separaría el acceso en dos roles específicos:
1. `support_readonly`: Con permisos exclusivamente de solo lectura (`SELECT`) sobre las tablas `orders` y `payments`.
2. `orders_operator`: Con permisos para leer y además actualizar (`UPDATE`) el estado en la tabla `orders`.

## 3. ¿Qué riesgo operativo detectas?
El riesgo operativo es **usar un solo rol compartido con permisos administrativos amplios** y permitir que la aplicación mantenga demasiadas conexiones abiertas al mismo tiempo, lo que podría tumbar el servidor por falta de memoria o permitir alteraciones de datos por error.

## 4. ¿El pooling sería relevante? ¿Por qué?
**Sí, es completamente relevante.** Si la aplicación de Webflix o el sistema de pedidos atiende muchas solicitudes por hora, el pooling permite reutilizar un grupo pequeño de conexiones en lugar de abrir y cerrar una nueva conexión por cada clic de usuario. Esto reduce drásticamente la sobrecarga y evita que la base de datos colapse.

## 5. ¿Cómo te ayuda esto a preparar el checkpoint de Clase 08?
Me ayuda porque en la Clase 08 deberé entregar una arquitectura limpia y segura para mi proyecto final. Al definir los roles mínimos (`readonly` y `operator`) y contemplar el uso de pooling, es una buena idea diseñar esta estrategia de seguridad y rendimiento que protegerá la base de datos de Webflix en producción.