-- Módulo «Solicitud de vacaciones»: copia de «Solicitud de permiso» con sus PROPIAS tablas (no comparten filas con los permisos).
-- `tipo`: 'Disfrute' o 'Pago'. `ejecutivo_cuenta`: quien debe aprobarla. Solo crea tablas nuevas: no toca ni cambia ninguna existente.
-- Sin clave foránea hacia `c_empleado` (esa tabla no está en este esquema); el vínculo con el empleado es por `empleado_id`, igual que en `c_solicitud_permiso`.
CREATE TABLE `c_solicitud_vacaciones` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `created_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `created_by` INTEGER NOT NULL,
    `observaciones` LONGTEXT NULL,
    `ejecutivo_cuenta` INTEGER NOT NULL,
    `empleado_id` INTEGER NOT NULL,
    `fecha_fin` DATETIME(0) NOT NULL,
    `fecha_inicio` DATETIME(0) NOT NULL,
    `firma_ejecutivo_cuenta_digital` LONGTEXT NULL,
    `firma_ejecutivo_cuenta_manual` LONGTEXT NULL,
    `firma_responsable` LONGTEXT NOT NULL,
    `reemplazo_obligatorio` INTEGER NULL,
    `turnos` LONGTEXT NOT NULL,
    `tipo` VARCHAR(15) NOT NULL,
    `plaza_id` INTEGER NOT NULL,
    `accionPersonal_id` INTEGER NULL,
    `estado` VARCHAR(15) NOT NULL DEFAULT 'pendiente',
    `empresa_id` INTEGER NOT NULL DEFAULT 0,
    `cliente_id` INTEGER NOT NULL DEFAULT 0,
    `division_id` INTEGER NOT NULL DEFAULT 0,
    `contrato_id` INTEGER NOT NULL DEFAULT 0,
    `corpo_id` INTEGER NOT NULL DEFAULT 0,
    `puesto_id` INTEGER NOT NULL DEFAULT 0,
    `isActive` BOOLEAN NOT NULL DEFAULT true,
    `motivo` LONGTEXT NOT NULL,
    `firma_empleado_manual` LONGTEXT NOT NULL,

    INDEX `c_solicitud_vacaciones_empleado_id_fkey`(`empleado_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

CREATE TABLE `c_archivos_solicitud_vacaciones` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `name` LONGTEXT NOT NULL,
    `type` VARCHAR(25) NOT NULL,
    `extension` VARCHAR(25) NOT NULL,
    `solicitud_id` INTEGER NOT NULL,
    `original_name` LONGTEXT NOT NULL,
    `is_main` BOOLEAN NOT NULL DEFAULT false,

    INDEX `c_archivos_solicitud_vacaciones_id_fkey`(`solicitud_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

ALTER TABLE `c_archivos_solicitud_vacaciones` ADD CONSTRAINT `c_archivos_solicitud_vacaciones_solicitud_id_fkey` FOREIGN KEY (`solicitud_id`) REFERENCES `c_solicitud_vacaciones`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- Registro del módulo en la lista de módulos liberados. Nace OCULTA (`is_visible` = false): se libera desde la pantalla «Visibilidad de módulos».
-- Es idempotente: si la fila ya existe no hace nada.
INSERT INTO `n_app_module_visibility` (`module_name`, `real_name`, `is_visible`)
SELECT 'vacation-request', 'Solicitud de vacaciones', false
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `n_app_module_visibility` WHERE `module_name` = 'vacation-request');
