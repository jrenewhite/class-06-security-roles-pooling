# Reporte - Home Activity 06

## 1. ¿Qué caso tomaste?

Tomé el proyecto CaféNube, un sistema para administrar las ventas e inventario de varias sucursales de una cafetería. El sistema registra productos vendidos, controla el inventario de insumos y permite consultar qué productos tienen mayor rotación en cada sucursal.

## 2. ¿Qué roles o permisos separarías?

Separaría los siguientes roles:

- **Administrador:** acceso completo a todas las tablas y operaciones.
- **Cajero:** registrar ventas y consultar productos disponibles, sin modificar inventario ni catálogos.
- **Encargado de inventario:** consultar y actualizar existencias e insumos, sin acceso para eliminar ventas.
- **Analista:** acceso de solo lectura para consultar ventas, productos e inventario y generar reportes.

## 3. ¿Qué riesgo operativo detectas?

El principal riesgo es utilizar un único usuario de base de datos con permisos completos para todos los empleados. Esto podría provocar modificaciones accidentales o no autorizadas en ventas, inventario o productos, afectando la operación y la confiabilidad de la información.

## 4. ¿El pooling sería relevante? ¿Por qué?

Sí. Si varias sucursales registran ventas al mismo tiempo, la aplicación abriría muchas conexiones hacia la base de datos. El connection pooling permite reutilizar conexiones existentes, disminuyendo la sobrecarga y mejorando el rendimiento del sistema.

## 5. ¿Cómo te ayuda esto a preparar el checkpoint de Clase 08?

Me ayuda a considerar desde el diseño del sistema aspectos relacionados con la seguridad y la operación. Además del modelo de datos, ahora también puedo definir qué usuarios accederán a la información, qué permisos tendrá cada uno y cómo preparar la aplicación para soportar múltiples conexiones de manera eficiente.