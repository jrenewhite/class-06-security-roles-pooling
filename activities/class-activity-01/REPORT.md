# Reporte - Class Activity 06.01

## 1. ¿Qué roles propusiste?
Dos roles:
1. `app_readonly`: Diseñado para consultas básicas o reportes que solo requieren leer información sin modificar nada.
2. `app_operator`: Diseñado para el personal operativo que necesita actualizar el estado de los pedidos (`order_status`), pero sin permisos para alterar datos sensibles como los pagos.

## 2. ¿Qué permiso restringirías más y por qué?
Restringiría al máximo los permisos de escritura y modificación (`UPDATE`, `DELETE`, `INSERT`) sobre las tablas críticas como `payments` (pagos). Esos permisos solo deben otorgarse de manera muy específica a procesos controlados para evitar fraudes, pérdidas de dinero o alteraciones accidentales en el historial financiero.

## 3. ¿Qué riesgo aparece si todo usa el mismo rol?
El mayor riesgo es la **falta de seguridad y control (vulnerabilidad)**. Si la aplicación web, los repartidores, el soporte técnico y los administradores usan el mismo rol con todos los privilegios, un error en el código o un hackeo en la app de reparto podría permitirle a cualquiera borrar toda la base de datos o modificar pagos legítimos.

## 4. ¿Qué duda te quedó sobre permisos
Me queda la duda de cómo se manejan estos roles cuando el sistema crece mucho. Por ejemplo, si tenemos cientos de empleados o diferentes microservicios, ¿es mejor crear un rol por cada tipo de empleado o se manejan grupos de roles más generales para no saturar el servidor?
