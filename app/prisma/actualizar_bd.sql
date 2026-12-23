-- AlterTable
ALTER TABLE `c_solicitud_vacaciones` ADD COLUMN `updated_at` DATETIME(0) NULL,
    ADD COLUMN `updated_by` INTEGER NULL;

-- AlterTable
ALTER TABLE `e_actividades` MODIFY `tipo_turno` VARCHAR(10) NULL DEFAULT 'D';

-- AlterTable
ALTER TABLE `e_actividades_puesto_plaza` MODIFY `marcada_at` DATETIME(3) NULL;

-- AlterTable
ALTER TABLE `e_movimiento_llave` ADD COLUMN `llave_devuelta` BOOLEAN NULL;
