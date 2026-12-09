-- Archivos del checklist de supervisión: fotos de la evaluación y archivos de los documentos del empleado (Planillas), con su registro para poder buscarlos.
-- Mismo molde que `c_archivos_solicitud_permiso`. Los registros anteriores siguen en `c_imagenes_checklist_supervision` (no se migran ni se tocan).
-- `origen`: 'evaluacion' (foto de una sección) o 'documento' (archivo de un documento del empleado); `documento_id`: id del documento en Planillas.
CREATE TABLE `c_archivos_checklist_supervision` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `name` LONGTEXT NOT NULL,
    `type` VARCHAR(25) NOT NULL,
    `extension` VARCHAR(25) NOT NULL,
    `checklist_id` INTEGER NOT NULL,
    `original_name` LONGTEXT NOT NULL,
    `is_main` BOOLEAN NOT NULL DEFAULT false,
    `origen` VARCHAR(25) NOT NULL DEFAULT 'evaluacion',
    `documento_id` INTEGER NULL,

    INDEX `c_archivos_checklist_supervision_id_fkey`(`checklist_id`),
    INDEX `c_archivos_checklist_supervision_doc_idx`(`documento_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

ALTER TABLE `c_archivos_checklist_supervision` ADD CONSTRAINT `c_archivos_checklist_supervision_checklist_id_fkey` FOREIGN KEY (`checklist_id`) REFERENCES `c_checklist_supervision`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;
