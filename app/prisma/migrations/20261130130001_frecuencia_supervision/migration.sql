-- Frecuencia de supervisión (#235 y #237): cuántas supervisiones (checklist de supervisión) debe recibir cada puesto por periodo.
-- Una regla por contrato, sucursal o puesto (`nivel` + `referencia_id`); para un puesto manda la más específica: puesto, luego sucursal, luego contrato.
-- `cantidad` es POR PUESTO y por periodo (`semanal`: lunes a domingo; `mensual`: mes calendario). `tolerancia` es cuántas supervisiones pueden faltar sin
-- considerarlo incumplimiento. Sin filas no hay frecuencia: el tablero sale vacío y el PNC automático no se registra.
CREATE TABLE `n_frecuencia_supervision` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `nivel` VARCHAR(10) NOT NULL,
    `referencia_id` INTEGER NOT NULL,
    `periodo` VARCHAR(10) NOT NULL,
    `cantidad` INTEGER NOT NULL,
    `tolerancia` INTEGER NOT NULL DEFAULT 0,
    `activo` BOOLEAN NOT NULL DEFAULT true,
    `created_at` DATETIME(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
    `updated_at` DATETIME(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
    `created_by` VARCHAR(100) NULL,

    UNIQUE INDEX `n_frecuencia_supervision_nivel_referencia_id_key`(`nivel`, `referencia_id`),
    INDEX `n_frecuencia_supervision_activo_idx`(`activo`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
