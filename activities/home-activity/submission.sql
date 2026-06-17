-- Caso tomado:
-- un sistema de pedidos con consultas de lectura para soporte y actualizaciones operativas para el equipo de pedidos

-- Roles o permisos:
-- support_readonly -> solo lectura sobre orders y payments
-- orders_operator -> lectura y actualizacion de estado en orders

-- Riesgo operativo:
-- usar un solo rol compartido con permisos amplios y demasiadas conexiones abiertas por la aplicacion

-- Pooling:
-- si la aplicacion atiende muchas solicitudes por hora, pooling si seria relevante para reducir sobrecarga de conexiones

-- Primera decision:
-- separar primero los roles y despues definir limites de conexion razonables en la capa de aplicacion
