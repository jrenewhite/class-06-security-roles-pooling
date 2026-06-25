# Reporte - Home Activity 06

## 1. ¿Qué caso tomaste?
El caso de un sistema de pedidos, donde el equipo de soporte realiza consultas de lectura sobre pedidos y pagos, mientras que el equipo de operaciones actualiza el estado de los pedidos.
## 2. ¿Qué roles o permisos separarías?
Separaría dos roles: support_readonly, con permisos únicamente de lectura sobre las tablas de pedidos y pagos, y orders_operator, con permisos de lectura y actualización del estado de los pedidos.
## 3. ¿Qué riesgo operativo detectas?
Utilizar un solo rol compartido con permisos demasiado amplios y mantener demasiadas conexiones abiertas.
## 4. ¿El pooling sería relevante? ¿Por qué?
Sería relevante porque la aplicación atiende muchas solicitudes por hora, al reutilizar conexiones en lugar de crear una nueva para cada solicitud se reduce la sobrecarga.
## 5. ¿Cómo te ayuda esto a preparar el checkpoint de Clase 08?
Me ayuda a identificar buenas prácticas para administrar usuarios, permisos y conexiones a la base de datos.