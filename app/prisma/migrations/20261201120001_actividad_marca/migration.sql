-- Cumplimiento de actividades (#238): cada ejecución guarda en qué turno (marca), quién y cuándo se marcó, para contar realizadas por turno.
-- Las filas anteriores quedan en NULL: su historial no es confiable para el %, porque «marcar» cerraba todos los pendientes de la plaza con la misma fecha.
ALTER TABLE `e_actividades_puesto_plaza`
    ADD COLUMN `marca_id` INTEGER NULL,
    ADD COLUMN `marcada_por` INTEGER NULL,
    ADD COLUMN `marcada_at` DATETIME(0) NULL;

CREATE INDEX `e_actividades_puesto_plaza_marca_id_idx` ON `e_actividades_puesto_plaza`(`marca_id`);
