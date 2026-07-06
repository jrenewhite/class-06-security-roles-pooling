# Reporte - Class Activity 06.01

## 1. ¿Qué roles propusiste?

Definí dos roles diferentes:
- **app_readonly**: Solo puede consultar datos en orders y payments. Tiene acceso a la BD pero no puede modificar nada.
- **app_operator**: Además de leer, puede cambiar el estado del pedido (order_status). Es el rol para trabajo operativo del día a día, sin permisos administrativos.

## 2. ¿Qué permiso restringirías más y por qué?

Limitaría el UPDATE exclusivamente a la columna `order_status`. Otros campos críticos como `customer_id`, `total_amount` o `created_at` no deberían ser tocados por este rol. De esta forma evito que cambios accidentales o intentos maliciosos rompan la consistencia de los datos.

## 3. ¿Qué riesgo aparece si todo usa el mismo rol?

Tendríamos problemas:
- Lectura y escritura juntas: cualquier error de código o ataque afecta información crítica
- Sin rastreo: imposible saber cuál usuario o sistema hizo cada cambio
- Todos tienen acceso total: si alguien se cuela, lo controla todo
- Error humano sin frenos: una consulta mal escrita borra o cambia datos importantes

## 4. ¿Qué duda te quedó sobre permisos?

Cómo decidir cuando un rol necesita cambiar varios campos pero no todos. Si app_operator además tuviera que actualizar shipping_address, ¿hasta dónde permito sin comprometer la seguridad?
