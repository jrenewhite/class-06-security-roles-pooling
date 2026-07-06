# Reporte - Class Activity 06.02

## 1. ¿Qué riesgo elegiste?

Tener un solo rol que hace todo: lectura, escritura y acciones administrativas. Sumado a eso, la aplicación abre muchas conexiones simultáneas sin control.

## 2. ¿Por qué ese riesgo importa?

Porque pasan varias cosas malas:
- Un error en una consulta o un ataque compromete toda la BD de una vez
- Nadie sabe quién cambió qué: sin trazabilidad es imposible auditar
- Demasiadas conexiones saturan el servidor y todo se ralentiza
- Si algo falla, es difícil recuperarse porque todo usa los mismos permisos

## 3. ¿Qué mitigación propusiste?

Dos cosas en paralelo:
1. **Crear múltiples roles**: uno solo para leer (support_readonly), otro para cambios operativos (orders_operator), cada uno con sus límites específicos
2. **Controlar conexiones**: usar herramientas como pgBouncer para que la aplicación no abra infinitas conexiones

## 4. ¿Qué tradeoff tiene tu mitigación?

- **Más trabajo de setup**: hay que configurar y mantener varios roles en lugar de uno
- **Pequeño delay**: el pooling agrega una mínima latencia en algunas consultas
- **Gestión de credenciales**: ahora hay múltiples usuarios/equipos que necesitan accesos distintos
- **Validación continua**: hay que revisar que la separación funcione y no sea ni muy abierta ni muy restrictiva
