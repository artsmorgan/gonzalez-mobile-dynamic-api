-- Formularios como actividad del puesto (#240): `tipo_formulario` (catálogo cerrado en el servidor; NULL = actividad normal) y, en cada ejecución,
-- el registro del formulario que la cumplió (`registro_tabla` + `registro_id`). `marca_id`, `marcada_por` y `marcada_at` ya los agregó 20261201120001.
ALTER TABLE `e_actividades` ADD COLUMN `tipo_formulario` VARCHAR(40) NULL;
ALTER TABLE `e_actividades_puesto_plaza` ADD COLUMN `registro_tabla` VARCHAR(64) NULL, ADD COLUMN `registro_id` INTEGER NULL;
