# Walkthrough

## Objetivo

Ver una separación mínima entre:

- rol de lectura
- rol de escritura
- operación permitida
- operación denegada

Y después conectar eso con una explicación simple de pooling.

## Paso 1 - Entrar a PostgreSQL

Dentro del devcontainer:

```bash
psql postgresql://developer:developer@postgres:5432/advanced_databases
```

## Paso 2 - Crear roles simples

```sql
CREATE ROLE sales_reader NOLOGIN;
CREATE ROLE sales_writer NOLOGIN;
```

## Paso 3 - Dar permisos mínimos

```sql
GRANT CONNECT ON DATABASE advanced_databases TO sales_reader, sales_writer;
GRANT USAGE ON SCHEMA public TO sales_reader, sales_writer;

GRANT SELECT ON customers, orders, payments TO sales_reader;
GRANT SELECT ON customers, orders, payments TO sales_writer;
GRANT UPDATE (order_status) ON orders TO sales_writer;
```

## Paso 4 - Probar acceso permitido

```sql
SET ROLE sales_reader;
SELECT order_id, order_status, total_amount
FROM orders
ORDER BY order_id;
RESET ROLE;
```

Aquí debe quedar claro:

- el rol de lectura sí puede consultar
- no necesita privilegios de escritura para hacer su trabajo

## Paso 5 - Probar acceso denegado

```sql
SET ROLE sales_reader;
UPDATE orders
SET order_status = 'paid'
WHERE order_id = 1001;
RESET ROLE;
```

Debe fallar porque `sales_reader` no debería actualizar datos.

## Paso 6 - Probar el rol de escritura

```sql
SET ROLE sales_writer;
UPDATE orders
SET order_status = 'paid'
WHERE order_id = 1001;
RESET ROLE;
```

Esta operación sí debería funcionar porque dimos permiso controlado de actualización.

## Paso 7 - Explicar pooling

No vamos a configurar infraestructura extra en esta demo.

La explicación conceptual es:

- abrir una conexión nueva para cada solicitud cuesta
- muchas conexiones simultáneas pueden saturar recursos
- un pool reutiliza conexiones para bajar ese costo operativo

## Qué remarcar al cerrar

- no todo usuario debe poder todo
- mínimo privilegio reduce riesgo
- pooling ayuda a operar mejor conexiones
- pooling no reemplaza buenas decisiones de seguridad
