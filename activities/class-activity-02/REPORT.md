# Reporte - Class Activity 06.02

## 1. ¿Qué riesgo elegiste?
Elegí el riesgo de **usar un mismo rol con permisos amplios para lectura, escritura y cambios administrativos** en toda la aplicación.

## 2. ¿Por qué ese riesgo importa?
Importa porque si una sola cuenta tiene el poder de hacer todo, cualquier error humano (como ejecutar un comando equivocado) o un hackeo en la aplicación web podría comprometer, alterar o borrar por completo toda la base de datos sin restricciones.

## 3. ¿Qué mitigación propusiste?
Dos medidas de mitigación:
1. **Separación de roles:** Crear un rol exclusivo para lectura (`readonly`) y otro operativo con permisos limitados.
2. **Pooling de conexiones:** Limitar las conexiones simultáneas desde la aplicación para evitar que el servidor se sature.

## 4. ¿Qué tradeoff tiene tu mitigación?
El tradeoff (costo o desventaja) es que **agrega más trabajo de configuración y mantenimiento**. Ahora el equipo de desarrollo debe gestionar las credenciales de múltiples roles en lugar de una sola, y monitorear correctamente el pool de conexiones para que la aplicación no se quede sin accesos disponibles.