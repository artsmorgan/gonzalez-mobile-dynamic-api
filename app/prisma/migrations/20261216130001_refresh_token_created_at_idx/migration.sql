-- Índice por fecha de creación en `refresh_token` (auditoría del servidor, issue #181, punto 3): el reporte de ingresos de usuario filtra por rango de
-- fechas y hoy recorre toda la tabla. Aditivo: no cambia datos.
CREATE INDEX `refresh_token_createdAt_idx` ON `refresh_token`(`createdAt`);
