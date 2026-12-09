-- Producto no conforme: asignación al ejecutivo de cuenta del puesto y vínculo con los registros de mantenimiento.
--
-- `ejecutivo_cuenta`: id del empleado ejecutivo de cuenta de la sucursal del puesto (el mismo criterio de las solicitudes de permiso). Permite que el
-- ejecutivo vea los PNC que le corresponden. Null en los PNC de antes: siguen visibles por la sucursal.
-- `mantenimiento_ids`: ids de `c_articulo_mantenimiento` que originaron el PNC, con comas a los lados (",12,34,") para buscar un id con `contains ",12,"`.
-- Cuando a uno de esos mantenimientos se le registra la acción o la fecha de solución, el PNC copia `accion_implementada` y `fecha_solucion`.
--
-- Ambas columnas admiten null: un servidor anterior, que no las conoce, sigue funcionando. DESPLEGAR ESTA MIGRACIÓN ANTES que el servidor.
ALTER TABLE `c_producto_no_conforme`
    ADD COLUMN `ejecutivo_cuenta` INTEGER NULL,
    ADD COLUMN `mantenimiento_ids` VARCHAR(500) NULL;

CREATE INDEX `c_producto_no_conforme_ejecutivo_idx` ON `c_producto_no_conforme`(`ejecutivo_cuenta`);
