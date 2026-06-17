-- Riesgo:
-- usar un mismo rol con permisos amplios para lectura, escritura y cambios administrativos

-- Mitigacion:
-- separar un rol de lectura y un rol operativo con permisos limitados
-- limitar conexiones simultaneas desde la aplicacion mediante pooling

-- Nota:
-- esta mitigacion agrega trabajo de configuracion, pero reduce riesgo operativo y de error humano
