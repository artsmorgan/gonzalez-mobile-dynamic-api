-- Solicitud de vacaciones: columnas de auditoría de la última modificación. Se añadieron al modelo después de la migración
-- `20261216120001_solicitud_vacaciones`, que ya está aplicada. Solo agrega columnas opcionales: no cambia datos existentes.
ALTER TABLE `c_solicitud_vacaciones`
    ADD COLUMN `updated_at` DATETIME(0) NULL,
    ADD COLUMN `updated_by` INTEGER NULL;
