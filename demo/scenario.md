# Escenario

Usaremos un mini-sistema de ventas con:

- `customers`
- `orders`
- `payments`

Sobre esa base mostraremos cómo un rol puede consultar y cómo otro puede actualizar, mientras una acción no autorizada debe fallar.

Después conectaremos esto con una explicación conceptual de connection pooling:

- menos aperturas innecesarias
- más control de conexiones
- menos sobrecarga operativa
