# Reporte - Home Activity 06

## 1. ¿Qué caso tomaste?
    Un sistema de pedidos con consultas de lectura para soporte y actualizaciones operativas para el equipo de pedidos.

## 2. ¿Qué roles o permisos separarías?
    support_readonly -> solo lectura sobre orders y payments
    orders_operator -> lectura y actualizacion de estado en orders

## 3. ¿Qué riesgo operativo detectas?
    Usar un solo rol compartido con permisos amplios y demasiadas conexiones abiertas por la aplicacion.


## 4. ¿El pooling sería relevante? ¿Por qué?
    Si la aplicacion atiende muchas solicitudes por hora, pooling si seria relevante para reducir sobrecarga de conexiones

## 5. ¿Cómo te ayuda esto a preparar el checkpoint de Clase 08?
    Me permite divertir roles para la base de datos.
