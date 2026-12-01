-- Producto no conforme automático (#230): el PNC deja de ser solo manual. Una regla de MonitoreApp puede registrarlo sola, con el registro que lo causó
-- como evidencia, y queda ABIERTO hasta que Administrativo o Supervisor lo cierra con su acción y su firma.
--
-- Los valores por defecto (`origen = 'manual'`, `estado = 'cerrado'`) hacen que un servidor anterior, que no conoce estas columnas, siga creando PNC
-- manuales sin cambios: todos los manuales llevan fecha de solución y firma, así que nacen cerrados. DESPLEGAR ESTA MIGRACIÓN ANTES que el servidor.
ALTER TABLE `c_producto_no_conforme`
    ADD COLUMN `origen` VARCHAR(12) NOT NULL DEFAULT 'manual',
    ADD COLUMN `regla` VARCHAR(40) NULL,
    ADD COLUMN `registro_tabla` VARCHAR(60) NULL,
    ADD COLUMN `registro_id` INTEGER NULL,
    ADD COLUMN `registro_origen` VARCHAR(255) NULL,
    ADD COLUMN `estado` VARCHAR(12) NOT NULL DEFAULT 'cerrado',
    ADD COLUMN `clave_unica` VARCHAR(191) NULL,
    -- Mientras un PNC automático está abierto no hay firma del responsable (`fecha_solucion` ya admitía null).
    MODIFY COLUMN `firma_responsable` LONGTEXT NULL;

-- `clave_unica` = regla + registro + día: la misma regla no crea dos PNC del mismo registro el mismo día (varios null no chocan: los manuales no la llevan).
CREATE UNIQUE INDEX `c_producto_no_conforme_clave_unica_key` ON `c_producto_no_conforme`(`clave_unica`);
CREATE INDEX `c_producto_no_conforme_origen_regla_estado_idx` ON `c_producto_no_conforme`(`origen`, `regla`, `estado`);
CREATE INDEX `c_producto_no_conforme_registro_idx` ON `c_producto_no_conforme`(`registro_tabla`, `registro_id`);

-- Los PNC que ya existían son manuales y están cerrados si tienen fecha de solución (todos la llevaban: era obligatoria).
UPDATE `c_producto_no_conforme` SET `estado` = IF(`fecha_solucion` IS NULL, 'abierto', 'cerrado');
