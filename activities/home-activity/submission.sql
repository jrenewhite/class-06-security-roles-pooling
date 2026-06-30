-- Caso tomado:
-- Sistema CaféNube para controlar ventas e inventario entre varias sucursales.

-- Roles o permisos:
-- administrador -> acceso completo a todas las tablas.
-- cajero -> registrar ventas y consultar productos disponibles.
-- encargado_inventario -> consultar y actualizar inventario e insumos.
-- analista -> solo lectura para consultar ventas, productos e inventario.

-- Riesgo operativo:
-- usar un solo usuario con permisos completos permitiría modificar
-- inventario, ventas o productos por error o de forma no autorizada.

-- Pooling:
-- si varias sucursales registran ventas al mismo tiempo,
-- el pooling ayuda a reutilizar conexiones y reducir la carga
-- sobre la base de datos.

-- Primera decision:
-- separar los roles de acceso antes de definir optimizaciones
-- de rendimiento como el connection pooling.