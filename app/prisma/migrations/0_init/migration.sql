-- CreateTable
CREATE TABLE `a_recovery_password_token` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `expira_en` INTEGER NOT NULL,
    `creacion` DATETIME(0) NOT NULL,
    `token` VARCHAR(255) NOT NULL,
    `empleadoId` INTEGER NOT NULL,

    INDEX `FK_E35A23BC952BE730`(`empleadoId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_acta_entre_producto` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `empresa_id` INTEGER NOT NULL,
    `cliente_id` INTEGER NOT NULL,
    `contrato_id` INTEGER NOT NULL,
    `corpo_id` INTEGER NOT NULL,
    `fecha` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `tipo_entrega` LONGTEXT NOT NULL,
    `mensual` LONGTEXT NOT NULL,
    `division` VARCHAR(25) NOT NULL,
    `detalle` LONGTEXT NOT NULL,
    `observaciones` LONGTEXT NOT NULL,
    `nombre_entrega` LONGTEXT NOT NULL,
    `cedula_entrega` VARCHAR(30) NOT NULL,
    `fecha_entrega` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `firma_entrega` LONGTEXT NULL,
    `nombre_recibe` LONGTEXT NOT NULL,
    `cedula_recibe` VARCHAR(30) NOT NULL,
    `fecha_recibe` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `firma_recibe` LONGTEXT NULL,
    `firma_responsable` LONGTEXT NOT NULL,
    `division_id` INTEGER NOT NULL,
    `puesto_id` INTEGER NOT NULL DEFAULT 0,
    `isActive` BOOLEAN NOT NULL DEFAULT true,
    `created_at` DATETIME(0) NULL,
    `created_by` INTEGER NULL,
    `updated_at` DATETIME(0) NULL,
    `updated_by` INTEGER NULL,
    `consecutivo` INTEGER NULL,

    UNIQUE INDEX `uq_acta_entre_producto_empresa_consecutivo`(`empresa_id`, `consecutivo`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_agenda_minuta` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `cliente_id` INTEGER NOT NULL,
    `corpo_id` INTEGER NOT NULL,
    `puesto_id` INTEGER NOT NULL,
    `numero` INTEGER NOT NULL,
    `titulo` VARCHAR(255) NOT NULL,
    `fecha` DATE NOT NULL,
    `hora_inicio` TIME(0) NOT NULL,
    `hora_fin` TIME(0) NOT NULL,
    `autor` LONGTEXT NOT NULL,
    `participantes` LONGTEXT NOT NULL,
    `acuerdos` LONGTEXT NOT NULL,
    `observaciones` LONGTEXT NOT NULL,
    `firma_responsable` LONGTEXT NOT NULL,
    `created_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `created_by` VARCHAR(191) NOT NULL,
    `temas_a_tratar` LONGTEXT NULL,
    `empresa_id` INTEGER NOT NULL DEFAULT 0,
    `division_id` INTEGER NOT NULL DEFAULT 0,
    `contrato_id` INTEGER NOT NULL DEFAULT 0,
    `isActive` BOOLEAN NOT NULL DEFAULT true,
    `estado` BOOLEAN NOT NULL DEFAULT false,
    `updated_at` DATETIME(0) NULL,
    `updated_by` INTEGER NULL,

    INDEX `c_agenda_minuta_cliente_id_fkey`(`cliente_id`),
    INDEX `c_agenda_minuta_corpo_id_fkey`(`corpo_id`),
    INDEX `c_agenda_minuta_puesto_id_fkey`(`puesto_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_imagenes_agenda_minuta` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `name` LONGTEXT NOT NULL,
    `agenda_id` INTEGER NOT NULL,
    `original_name` LONGTEXT NOT NULL,

    INDEX `c_imagenes_agenda_minuta_id_fkey`(`agenda_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_anexos_quejas` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `name` LONGTEXT NOT NULL,
    `original_name` LONGTEXT NOT NULL,
    `type` VARCHAR(25) NOT NULL,
    `extension` VARCHAR(25) NOT NULL,
    `queja_id` INTEGER NOT NULL,

    INDEX `c_anexos_quejas_queja_id_fkey`(`queja_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_apertura_cierre_puesto` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `cliente_id` INTEGER NOT NULL,
    `corpo_id` INTEGER NOT NULL,
    `puesto_id` INTEGER NOT NULL,
    `tipo` VARCHAR(191) NOT NULL,
    `actividades` LONGTEXT NOT NULL,
    `inventario` LONGTEXT NOT NULL,
    `otras_observaciones` LONGTEXT NULL,
    `nombre_representante_cliente` VARCHAR(255) NOT NULL,
    `created_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `created_by` INTEGER NOT NULL,
    `fecha` DATETIME(3) NOT NULL,
    `firma_representante_empresa_entrante` LONGTEXT NULL,
    `firma_representante_empresa_saliente` LONGTEXT NULL,
    `firma_responsable` LONGTEXT NOT NULL,
    `nombre_representante_empresa_entrante` VARCHAR(255) NOT NULL,
    `nombre_representante_empresa_saliente` VARCHAR(255) NOT NULL,
    `firma_representante_cliente` LONGTEXT NULL,
    `division_id` INTEGER NOT NULL,
    `empresa_id` INTEGER NOT NULL DEFAULT 0,
    `contrato_id` INTEGER NOT NULL DEFAULT 0,
    `isActive` BOOLEAN NOT NULL DEFAULT true,
    `updated_at` DATETIME(0) NULL,
    `updated_by` INTEGER NULL,

    INDEX `c_apertura_cierre_puesto_cliente_id_fkey`(`cliente_id`),
    INDEX `c_apertura_cierre_puesto_corpo_id_fkey`(`corpo_id`),
    INDEX `c_apertura_cierre_puesto_division_id_fkey`(`division_id`),
    INDEX `c_apertura_cierre_puesto_puesto_id_fkey`(`puesto_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_archivos_adjuntos_articulo_mantenimiento` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `name` LONGTEXT NOT NULL,
    `original_name` LONGTEXT NOT NULL,
    `type` VARCHAR(25) NOT NULL,
    `extension` VARCHAR(25) NOT NULL,
    `activo_mantenimiento_id` INTEGER NOT NULL,

    INDEX `c_archivos_adjuntos_articulo_mantenimiento_activo_mantenimi_fkey`(`activo_mantenimiento_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_archivos_aporte_incidente` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `name` LONGTEXT NOT NULL,
    `original_name` LONGTEXT NOT NULL,
    `type` VARCHAR(25) NOT NULL,
    `extension` VARCHAR(25) NOT NULL,
    `contribucion_id` INTEGER NOT NULL,

    INDEX `c_archivos_aporte_incidente_contribucion_id_fkey`(`contribucion_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_archivos_incidente` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `name` LONGTEXT NOT NULL,
    `original_name` LONGTEXT NOT NULL,
    `type` VARCHAR(25) NOT NULL,
    `extension` VARCHAR(25) NOT NULL,
    `incidente_id` INTEGER NOT NULL,

    INDEX `c_archivos_incidente_incidente_id_fkey`(`incidente_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_articulo_mantenimiento` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `articulo_plan_id` INTEGER NULL,
    `articulo_asignado_id` INTEGER NULL,
    `estado` VARCHAR(55) NOT NULL,
    `cantidad_necesaria` INTEGER NOT NULL,
    `cantidad_real` INTEGER NOT NULL,
    `observaciones` LONGTEXT NOT NULL,
    `fecha_solucion` DATETIME(0) NULL,
    `accion` VARCHAR(55) NULL,
    `fecha_inicio` DATETIME(0) NULL,
    `numero_boleta_proveeduria` LONGTEXT NULL,
    `tipo` LONGTEXT NULL,
    `marca` LONGTEXT NULL,
    `modelo` LONGTEXT NULL,
    `serie_placa` LONGTEXT NULL,
    `marca_nuevo` LONGTEXT NULL,
    `modelo_nuevo` LONGTEXT NULL,
    `serie_placa_nuevo` LONGTEXT NULL,
    `categoria` LONGTEXT NULL,
    `tipo_mantenimiento_art` LONGTEXT NULL,
    `fecha_salida` DATETIME(0) NULL,
    `fecha_entrada` DATETIME(0) NULL,
    `kilometraje` INTEGER NULL,
    `mant_armas_form` LONGTEXT NULL,
    `categoria_mantinimiento` LONGTEXT NULL,
    `detalle` LONGTEXT NULL,
    `numero_fc` LONGTEXT NULL,
    `proveedor` LONGTEXT NULL,
    `costo_mo` INTEGER NULL,
    `costo_i` INTEGER NULL,
    `iva` INTEGER NULL,
    `costo_total` INTEGER NULL,
    `fecha_fin` DATETIME(0) NULL,
    `reincidencia_treinta_dias` BOOLEAN NULL,
    `tipo_mant_art_reincid` LONGTEXT NULL,
    `created_at` DATETIME(0) NOT NULL,
    `updated_at` DATETIME(0) NOT NULL,
    `created_by` INTEGER NULL,
    `updated_by` INTEGER NULL,

    INDEX `c_articulo_mantenimiento_articulo_asignado_id_fkey`(`articulo_asignado_id`),
    INDEX `c_articulo_mantenimiento_articulo_plan_id_fkey`(`articulo_plan_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_bitacora_vehiculo_detenido` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `tipo` VARCHAR(52) NOT NULL,
    `informacion_general` LONGTEXT NOT NULL,
    `informacion_revision` LONGTEXT NOT NULL,
    `movimientos_vehiculos` LONGTEXT NOT NULL,
    `observaciones` LONGTEXT NOT NULL,
    `firma_responsable` LONGTEXT NOT NULL,
    `created_by` INTEGER NOT NULL,
    `created_at` DATETIME(0) NOT NULL,
    `cliente_id` INTEGER NOT NULL,
    `empresa_id` INTEGER NOT NULL,
    `sucursal_id` INTEGER NOT NULL,
    `uso_id` INTEGER NULL,
    `vehiculo_id` INTEGER NULL,
    `division_id` INTEGER NOT NULL,
    `contrato_id` INTEGER NOT NULL DEFAULT 0,
    `puesto_id` INTEGER NOT NULL DEFAULT 0,
    `isActive` BOOLEAN NOT NULL DEFAULT true,
    `updated_at` DATETIME(0) NULL,
    `updated_by` INTEGER NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_boleta_apreciacion_vulnerabilidad` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `cliente_id` INTEGER NOT NULL,
    `corpo_id` INTEGER NOT NULL,
    `puesto_id` INTEGER NOT NULL,
    `fecha` DATETIME(0) NOT NULL,
    `enlace` VARCHAR(255) NOT NULL,
    `nombre_solicitante` VARCHAR(255) NOT NULL,
    `boleta` LONGTEXT NOT NULL,
    `metricas_vulnerablidad` LONGTEXT NOT NULL,
    `observaciones` LONGTEXT NULL,
    `firma_solicitante` LONGTEXT NULL,
    `firma_responsable` LONGTEXT NOT NULL,
    `empresa_id` INTEGER NOT NULL DEFAULT 0,
    `division_id` INTEGER NOT NULL DEFAULT 0,
    `contrato_id` INTEGER NOT NULL DEFAULT 0,
    `isActive` BOOLEAN NOT NULL DEFAULT true,
    `created_at` DATETIME(0) NULL,
    `created_by` INTEGER NULL,
    `updated_at` DATETIME(0) NULL,
    `updated_by` INTEGER NULL,

    INDEX `c_boleta_apreciacion_vulnerabilidad_cliente_id_fkey`(`cliente_id`),
    INDEX `c_boleta_apreciacion_vulnerabilidad_corpo_id_fkey`(`corpo_id`),
    INDEX `c_boleta_apreciacion_vulnerabilidad_puesto_id_fkey`(`puesto_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_cambios_apps_modules` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `nombre_tabla` LONGTEXT NOT NULL,
    `registro_id` INTEGER NOT NULL,
    `cambios` LONGTEXT NOT NULL,
    `created_at` DATETIME(0) NOT NULL,
    `created_by` INTEGER NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_categoria_mantenimiento` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `nombre` VARCHAR(255) NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_checklist_supervision` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `cliente_id` INTEGER NOT NULL,
    `division_id` INTEGER NOT NULL,
    `corpo_id` INTEGER NOT NULL,
    `puesto_id` INTEGER NOT NULL,
    `empleado_id` INTEGER NOT NULL DEFAULT 0,
    `empleado_nombre` VARCHAR(255) NOT NULL DEFAULT '',
    `empleado_codigo` VARCHAR(50) NOT NULL DEFAULT '',
    `ejecutivo_cuenta` VARCHAR(55) NOT NULL,
    `evaluacion` LONGTEXT NOT NULL,
    `firma_responsable` LONGTEXT NOT NULL,
    `created_by` INTEGER NOT NULL,
    `created_at` DATETIME(0) NOT NULL,
    `fecha` DATETIME(0) NOT NULL,
    `hora_inicio` TIME(0) NOT NULL DEFAULT '00:00:00',
    `hora_fin` TIME(0) NOT NULL DEFAULT '00:00:00',
    `firma_supervisor` LONGTEXT NULL,
    `articulos_puesto` LONGTEXT NOT NULL,
    `empresa_id` INTEGER NOT NULL DEFAULT 0,
    `contrato_id` INTEGER NOT NULL DEFAULT 0,
    `isActive` BOOLEAN NOT NULL DEFAULT true,
    `updated_at` DATETIME(0) NULL,
    `updated_by` INTEGER NULL,

    INDEX `c_checklist_supervision_cliente_id_fkey`(`cliente_id`),
    INDEX `c_checklist_supervision_corpo_id_fkey`(`corpo_id`),
    INDEX `c_checklist_supervision_puesto_id_fkey`(`puesto_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_contribucion_incidente` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `incidente_id` INTEGER NOT NULL,
    `empleado_id` INTEGER NOT NULL,
    `aporte` LONGTEXT NOT NULL,
    `rol_aporte` VARCHAR(25) NOT NULL,
    `created_at` DATETIME(0) NOT NULL,
    `firma_aporte_tercero` LONGTEXT NULL,
    `nombre_aporte` VARCHAR(191) NULL,

    INDEX `c_contribucion_incidente_empleado_id_fkey`(`empleado_id`),
    INDEX `c_contribucion_incidente_incidente_id_fkey`(`incidente_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_control_asistencia` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `empresa_id` INTEGER NOT NULL,
    `contrato_id` INTEGER NOT NULL,
    `corpo_id` INTEGER NOT NULL,
    `turno` VARCHAR(191) NOT NULL,
    `total_presentes` INTEGER NOT NULL,
    `colaboradores` LONGTEXT NOT NULL,
    `created_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `created_by` INTEGER NOT NULL,
    `firma_responsable` LONGTEXT NOT NULL,
    `division_id` INTEGER NOT NULL,
    `cliente_id` INTEGER NOT NULL,
    `fecha` DATETIME(0) NOT NULL,
    `puesto_id` INTEGER NOT NULL DEFAULT 0,
    `isActive` BOOLEAN NOT NULL DEFAULT true,
    `total_empleados_turno` INTEGER NOT NULL DEFAULT 0,
    `nombre_supervisor` LONGTEXT NULL,
    `firma_manual_supervisor` LONGTEXT NULL,
    `comentarios` LONGTEXT NULL,
    `updated_at` DATETIME(0) NULL,
    `updated_by` INTEGER NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_empleado_almuerzo` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `empleadoId` INTEGER NOT NULL,
    `pausas` LONGTEXT NOT NULL,
    `inicio` DATETIME(0) NOT NULL,
    `fin` DATETIME(0) NOT NULL,
    `es_manual` BOOLEAN NOT NULL DEFAULT false,
    `cedula_empleado` LONGTEXT NOT NULL,
    `empleado_nombre` LONGTEXT NOT NULL,
    `firma_empleado` LONGTEXT NOT NULL,
    `minutos_almuerzo` DOUBLE NOT NULL,
    `empresa_id` INTEGER NOT NULL DEFAULT 0,
    `cliente_id` INTEGER NOT NULL DEFAULT 0,
    `division_id` INTEGER NOT NULL DEFAULT 0,
    `contrato_id` INTEGER NOT NULL DEFAULT 0,
    `corpo_id` INTEGER NOT NULL DEFAULT 0,
    `puesto_id` INTEGER NOT NULL DEFAULT 0,
    `isActive` BOOLEAN NOT NULL DEFAULT true,
    `marca_id` INTEGER NOT NULL,
    `created_at` DATETIME(0) NULL,
    `updated_at` DATETIME(0) NULL,
    `updated_by` INTEGER NULL,

    INDEX `empleadoId_almuerzo_fkey`(`empleadoId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_empleado_notification` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `empleadoId` INTEGER NOT NULL,
    `notificationId` INTEGER NOT NULL,
    `watched` BOOLEAN NOT NULL DEFAULT false,

    INDEX `c_empleado_notification_notificationId_fkey`(`notificationId`),
    INDEX `c_plaza_notification_empleadoId_fkey`(`empleadoId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_encuesta_cliente` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `empresa_id` INTEGER NOT NULL,
    `cliente_id` INTEGER NOT NULL,
    `corpo_id` INTEGER NOT NULL,
    `puesto_id` INTEGER NOT NULL,
    `division_id` INTEGER NOT NULL,
    `responsable_id` INTEGER NOT NULL,
    `fecha` DATE NOT NULL,
    `evaluaciones` LONGTEXT NOT NULL,
    `created_at` DATETIME(0) NOT NULL,
    `firma_responsable` LONGTEXT NOT NULL,
    `nombre_evaluado` VARCHAR(45) NOT NULL,
    `cedula_evaluado` VARCHAR(25) NOT NULL,
    `cedula_responsable` VARCHAR(25) NOT NULL,
    `nombre_responsable` VARCHAR(45) NOT NULL,
    `email_evaluado` VARCHAR(50) NOT NULL,
    `firma_evaluado` LONGTEXT NULL,
    `telefono_evaluado` VARCHAR(25) NOT NULL,
    `empresa_evaluado` VARCHAR(55) NOT NULL,
    `observaciones` LONGTEXT NOT NULL,
    `contrato_id` INTEGER NOT NULL DEFAULT 0,
    `isActive` BOOLEAN NOT NULL DEFAULT true,
    `created_by` INTEGER NULL,
    `updated_at` DATETIME(0) NULL,
    `updated_by` INTEGER NULL,

    INDEX `c_encuesta_cliente_cliente_id_fkey`(`cliente_id`),
    INDEX `c_encuesta_cliente_corpo_id_fkey`(`corpo_id`),
    INDEX `c_encuesta_cliente_division_id_fkey`(`division_id`),
    INDEX `c_encuesta_cliente_empresa_id_fkey`(`empresa_id`),
    INDEX `c_encuesta_cliente_puesto_id_fkey`(`puesto_id`),
    INDEX `c_encuesta_cliente_responsable_id_fkey`(`responsable_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_evaluacion_empleado` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `nombre_empleado` VARCHAR(45) NOT NULL,
    `cedula_empleado` VARCHAR(45) NOT NULL,
    `corpo_id` INTEGER NOT NULL,
    `puesto_id` INTEGER NOT NULL,
    `plaza_id` INTEGER NOT NULL,
    `empleado_id` INTEGER NOT NULL,
    `evaluador_id` INTEGER NOT NULL,
    `tipo` VARCHAR(25) NOT NULL,
    `fecha_ingreso` DATE NOT NULL,
    `fecha_evaluacion` DATE NOT NULL,
    `evaluacion` LONGTEXT NOT NULL,
    `comentarios` LONGTEXT NOT NULL,
    `nombre_evaluador` VARCHAR(45) NOT NULL,
    `firma_evaluador` LONGTEXT NOT NULL,
    `firma_empleado` LONGTEXT NULL,
    `created_at` DATETIME(0) NOT NULL,
    `firma_empleado_manual` LONGTEXT NULL,
    `empresa_id` INTEGER NOT NULL DEFAULT 0,
    `cliente_id` INTEGER NOT NULL DEFAULT 0,
    `division_id` INTEGER NOT NULL DEFAULT 0,
    `contrato_id` INTEGER NOT NULL DEFAULT 0,
    `isActive` BOOLEAN NOT NULL DEFAULT false,
    `created_by` INTEGER NULL,
    `updated_at` DATETIME(0) NULL,
    `updated_by` INTEGER NULL,

    INDEX `c_evaluacion_empleado_corpo_id_fkey`(`corpo_id`),
    INDEX `c_evaluacion_empleado_plaza_id_fkey`(`plaza_id`),
    INDEX `c_evaluacion_empleado_puesto_id_fkey`(`puesto_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_imagenes_acta_entrega_producto` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `name` LONGTEXT NOT NULL,
    `acta_id` INTEGER NOT NULL,

    INDEX `c_imagenes_acta_entrega_producto_acta_id_fkey`(`acta_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_imagenes_apertura_cierre_puesto` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `name` LONGTEXT NOT NULL,
    `apetura_cierre_id` INTEGER NOT NULL,
    `original_name` LONGTEXT NOT NULL,

    INDEX `c_imagenes_apertura_cierre_puesto_apetura_cierre_id_fkey`(`apetura_cierre_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_imagenes_control_asistencia` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `name` LONGTEXT NOT NULL,
    `control_id` INTEGER NOT NULL,
    `original_name` LONGTEXT NOT NULL,

    INDEX `c_imagenes_control_asistencia_control_id_fkey`(`control_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_imagenes_vehiculos_corporativos` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `name` LONGTEXT NOT NULL,
    `vehiculo_id` INTEGER NOT NULL,

    INDEX `c_imagenes_vehiculos_corporativos_vehiculo_id_fkey`(`vehiculo_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_incidente` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `corpo_id` INTEGER NOT NULL,
    `ejecutivo_cuenta` INTEGER NOT NULL,
    `fecha_incidente` DATE NOT NULL,
    `fecha_reporte` DATE NOT NULL,
    `nombre_responsable` VARCHAR(45) NOT NULL,
    `clasificacion` INTEGER NOT NULL,
    `descripcion` LONGTEXT NOT NULL,
    `involucrados` LONGTEXT NOT NULL,
    `fecha_libro_novedades` LONGTEXT NOT NULL,
    `nombre_responsable_atencion` VARCHAR(45) NOT NULL,
    `solucion` LONGTEXT NULL,
    `fecha_solucion` DATE NULL,
    `fecha_real_solucion` DATE NULL,
    `costo_asociado` LONGTEXT NULL,
    `consecutivo_informe` LONGTEXT NULL,
    `link_informe` LONGTEXT NULL,
    `cliente_id` INTEGER NOT NULL DEFAULT 0,
    `empresa_id` INTEGER NOT NULL DEFAULT 0,
    `estado` BOOLEAN NOT NULL,
    `created_at` DATETIME(0) NOT NULL,
    `created_by` INTEGER NOT NULL,
    `division_id` INTEGER NOT NULL DEFAULT 0,
    `contrato_id` INTEGER NOT NULL DEFAULT 0,
    `puesto_id` INTEGER NOT NULL DEFAULT 0,
    `isActive` BOOLEAN NOT NULL DEFAULT false,
    `updated_at` DATETIME(0) NULL,
    `updated_by` INTEGER NULL,

    INDEX `c_incidente_clasificacion_fkey`(`clasificacion`),
    INDEX `c_incidente_cliente_id_fkey`(`cliente_id`),
    INDEX `c_incidente_corpo_id_fkey`(`corpo_id`),
    INDEX `c_incidente_ejecutivo_cuenta_fkey`(`ejecutivo_cuenta`),
    INDEX `c_incidente_empresa_id_fkey`(`empresa_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_maestro_quejas` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `empresa_id` INTEGER NOT NULL,
    `cliente_id` INTEGER NOT NULL,
    `contrato_id` INTEGER NOT NULL,
    `corpo_id` INTEGER NOT NULL,
    `puesto_id` INTEGER NOT NULL,
    `plaza_id` INTEGER NOT NULL,
    `sociedad` VARCHAR(191) NOT NULL,
    `nombre_realiza_queja` VARCHAR(191) NOT NULL,
    `cliente` VARCHAR(191) NOT NULL,
    `empresa_presenta_queja` VARCHAR(191) NOT NULL,
    `persona_presenta_queja` VARCHAR(191) NOT NULL,
    `medio_recepcion_queja` VARCHAR(191) NOT NULL,
    `tipo_cliente` VARCHAR(191) NOT NULL,
    `ubicacion` VARCHAR(191) NOT NULL,
    `nivel_queja` VARCHAR(191) NOT NULL,
    `fecha_queja` VARCHAR(191) NOT NULL,
    `motivo_queja` VARCHAR(191) NOT NULL,
    `descripcion_queja` LONGTEXT NOT NULL,
    `fecha_inicio` VARCHAR(191) NOT NULL,
    `fecha_revision` VARCHAR(191) NOT NULL,
    `resolucion_queja` LONGTEXT NOT NULL,
    `estado` VARCHAR(191) NOT NULL,
    `accion_correctiva_preventiva` VARCHAR(191) NOT NULL,
    `created_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `created_by` VARCHAR(191) NOT NULL,
    `firma_responsable` LONGTEXT NOT NULL,
    `division_id` INTEGER NOT NULL DEFAULT 0,
    `isActive` BOOLEAN NOT NULL DEFAULT false,
    `estimacion_dannio` LONGTEXT NULL,
    `tipo_queja` LONGTEXT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_mantenimiento_vehiculos_corporativos` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `vehiculo_id` INTEGER NOT NULL,
    `fecha` DATETIME(0) NOT NULL,
    `tipo` VARCHAR(25) NOT NULL,
    `mantenimiento` LONGTEXT NOT NULL,
    `diagnostico` LONGTEXT NOT NULL,
    `kilometraje_siguiente_revision` INTEGER NOT NULL,
    `firma_responsable` LONGTEXT NOT NULL,
    `imagen_antes` LONGTEXT NOT NULL,
    `imagen_despues` LONGTEXT NOT NULL,
    `created_by` INTEGER NOT NULL,
    `created_at` DATETIME(0) NOT NULL,
    `firma_mecanico` LONGTEXT NULL,
    `nombre_mecanico` LONGTEXT NOT NULL,

    INDEX `c_mantenimiento_vehiculos_corporativos_vehiculo_id_fkey`(`vehiculo_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_movimientos_articulo_mantenimiento` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `articulo_plan_id` INTEGER NULL,
    `articulo_asignado_id` INTEGER NULL,
    `nombre_persona_recibe` VARCHAR(255) NOT NULL,
    `nombre_persona_entrega` VARCHAR(255) NOT NULL,
    `departamento` VARCHAR(255) NOT NULL,
    `telefono` VARCHAR(20) NOT NULL,
    `entrega` VARCHAR(255) NOT NULL,
    `recibe` VARCHAR(255) NOT NULL,
    `fecha` DATE NOT NULL,
    `hora` TIME(0) NOT NULL,
    `firma_entrega` LONGTEXT NULL,
    `firma_recibe` LONGTEXT NULL,
    `firma_responsable` LONGTEXT NOT NULL,

    INDEX `c_movimientos_articulo_mantenimiento_articulo_asignado_id_fkey`(`articulo_asignado_id`),
    INDEX `c_movimientos_articulo_mantenimiento_articulo_plan_id_fkey`(`articulo_plan_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_notas_voz` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `empresa_id` INTEGER NOT NULL,
    `cliente_id` INTEGER NOT NULL,
    `corpo_id` INTEGER NOT NULL,
    `puesto_id` INTEGER NULL,
    `titulo` LONGTEXT NOT NULL,
    `descripcion` LONGTEXT NOT NULL,
    `path` LONGTEXT NOT NULL,
    `transcripcion` LONGTEXT NOT NULL,
    `firma_responsable` LONGTEXT NOT NULL,
    `created_by` INTEGER NOT NULL,
    `created_at` DATETIME(0) NOT NULL,
    `division_id` INTEGER NOT NULL DEFAULT 0,
    `contrato_id` INTEGER NOT NULL DEFAULT 0,
    `isActive` BOOLEAN NOT NULL DEFAULT true,
    `updated_at` DATETIME(0) NULL,
    `updated_by` INTEGER NULL,

    INDEX `c_notas_voz_cliente_id_fkey`(`cliente_id`),
    INDEX `c_notas_voz_corpo_id_fkey`(`corpo_id`),
    INDEX `c_notas_voz_empresa_id_fkey`(`empresa_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_notifications` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `title` LONGTEXT NOT NULL,
    `description` LONGTEXT NOT NULL,
    `created_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_plaza_notification` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `plazaId` INTEGER NOT NULL,
    `notificationId` INTEGER NOT NULL,
    `watched` BOOLEAN NOT NULL DEFAULT false,

    INDEX `c_plaza_notification_notificationId_fkey`(`notificationId`),
    INDEX `c_plaza_notification_plazaId_fkey`(`plazaId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_producto_no_conforme` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `cliente_id` INTEGER NOT NULL,
    `corpo_id` INTEGER NOT NULL,
    `fecha_identificacion` DATE NULL,
    `responsable_cuenta` VARCHAR(50) NULL,
    `tipo_servicio_no_conforme` VARCHAR(50) NULL,
    `persona_identifico_pnc` VARCHAR(255) NULL,
    `descripcion` LONGTEXT NULL,
    `persona_origino_pnc` VARCHAR(255) NULL,
    `accion_implementada` LONGTEXT NULL,
    `fecha_solucion` DATE NULL,
    `responsable_aprobar` LONGTEXT NULL,
    `created_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `created_by` VARCHAR(191) NOT NULL,
    `firma_persona_identifico_pnc` LONGTEXT NULL,
    `firma_persona_origino_pnc` LONGTEXT NULL,
    `firma_responsable` LONGTEXT NULL,
    `empresa_id` INTEGER NOT NULL,
    `division_id` INTEGER NOT NULL,
    `contrato_id` INTEGER NOT NULL,
    `puesto_id` INTEGER NOT NULL,
    `isActive` BOOLEAN NOT NULL DEFAULT true,
    `origen` VARCHAR(12) NOT NULL DEFAULT 'manual',
    `regla` VARCHAR(40) NULL,
    `registro_tabla` VARCHAR(60) NULL,
    `registro_id` INTEGER NULL,
    `registro_origen` VARCHAR(255) NULL,
    `estado` VARCHAR(12) NOT NULL DEFAULT 'cerrado',
    `clave_unica` VARCHAR(191) NULL,
    `ejecutivo_cuenta` INTEGER NULL,
    `mantenimiento_ids` VARCHAR(500) NULL,

    UNIQUE INDEX `c_producto_no_conforme_clave_unica_key`(`clave_unica`),
    INDEX `c_producto_no_conforme_cliente_id_fkey`(`cliente_id`),
    INDEX `c_producto_no_conforme_corpo_id_fkey`(`corpo_id`),
    INDEX `c_producto_no_conforme_origen_regla_estado_idx`(`origen`, `regla`, `estado`),
    INDEX `c_producto_no_conforme_registro_idx`(`registro_tabla`, `registro_id`),
    INDEX `c_producto_no_conforme_ejecutivo_idx`(`ejecutivo_cuenta`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_puesto_notas` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `titulo` VARCHAR(255) NOT NULL,
    `description` LONGTEXT NOT NULL,
    `categoria_id` INTEGER NULL,
    `puesto_id` INTEGER NOT NULL,
    `created_at` DATETIME(0) NOT NULL,
    `updated_at` DATETIME(0) NOT NULL,
    `relevancia` VARCHAR(16) NULL,
    `firma_manual_responsable` LONGTEXT NULL,
    `firma_responsable` LONGTEXT NOT NULL,
    `is_modified` BOOLEAN NOT NULL DEFAULT false,
    `empresa_id` INTEGER NOT NULL,
    `cliente_id` INTEGER NOT NULL DEFAULT 0,
    `division_id` INTEGER NOT NULL DEFAULT 0,
    `contrato_id` INTEGER NOT NULL DEFAULT 0,
    `corpo_id` INTEGER NOT NULL DEFAULT 0,
    `isActive` BOOLEAN NOT NULL DEFAULT true,
    `created_by` INTEGER NULL,
    `updated_by` INTEGER NULL,

    INDEX `puesto_id_notas_fkey`(`puesto_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_registro_induccion_general` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `empresa_id` INTEGER NOT NULL,
    `cliente_id` INTEGER NOT NULL,
    `corpo_id` INTEGER NOT NULL,
    `division` VARCHAR(50) NOT NULL,
    `fecha` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `temas_a_tratar` LONGTEXT NOT NULL,
    `firma_responsable` LONGTEXT NOT NULL,
    `created_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `created_by` VARCHAR(191) NOT NULL,
    `division_id` INTEGER NOT NULL DEFAULT 0,
    `contrato_id` INTEGER NOT NULL DEFAULT 0,
    `puesto_id` INTEGER NOT NULL DEFAULT 0,
    `isActive` BOOLEAN NOT NULL DEFAULT true,

    INDEX `c_registro_induccion_general_cliente_id_fkey`(`cliente_id`),
    INDEX `c_registro_induccion_general_corpo_id_fkey`(`corpo_id`),
    INDEX `c_registro_induccion_general_empresa_id_fkey`(`empresa_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_registro_induccion_recorrido` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `empresa_id` INTEGER NOT NULL,
    `cliente_id` INTEGER NOT NULL,
    `contrato_id` INTEGER NOT NULL DEFAULT 0,
    `corpo_id` INTEGER NOT NULL,
    `puesto_id` INTEGER NOT NULL DEFAULT 0,
    `plaza_id` INTEGER NOT NULL,
    `fecha` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `renglon_edificio` VARCHAR(191) NOT NULL,
    `tipo_capacitacion` VARCHAR(20) NULL,
    `supervisor_cliente` VARCHAR(191) NULL,
    `supervisor_corporacion` VARCHAR(191) NOT NULL,
    `temas_desarrollados` LONGTEXT NOT NULL,
    `aspectos_especificos` LONGTEXT NOT NULL,
    `firma_supervisor` LONGTEXT NULL,
    `created_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `created_by` VARCHAR(191) NOT NULL,
    `division` VARCHAR(191) NOT NULL,
    `firma_responsable` LONGTEXT NOT NULL,
    `isActive` BOOLEAN NOT NULL DEFAULT true,
    `division_id` INTEGER NOT NULL DEFAULT 0,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_solicitud_permiso` (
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
    `updated_at` DATETIME(0) NULL,
    `updated_by` INTEGER NULL,

    INDEX `c_solicitud_permiso_empleado_id_fkey`(`empleado_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_usos_vehiculos_corporativos` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `bitacora_id` INTEGER NULL,
    `vehiculo_id` INTEGER NOT NULL,
    `nombre_conductor` VARCHAR(55) NOT NULL,
    `fecha` DATETIME(0) NOT NULL,
    `combustible_inicio` LONGTEXT NOT NULL,
    `combustible_fin` LONGTEXT NOT NULL,
    `km_inicio` INTEGER NOT NULL,
    `km_fin` INTEGER NOT NULL,
    `motivo` LONGTEXT NOT NULL,
    `firma_responsable` LONGTEXT NOT NULL,
    `codigo_conductor` VARCHAR(55) NOT NULL,
    `firma_conductor` LONGTEXT NULL,
    `fin` DATETIME(0) NOT NULL,
    `inicio` DATETIME(0) NOT NULL,

    INDEX `c_usos_vehiculos_corporativos_vehiculo_id_fkey`(`vehiculo_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_vehiculos_corporativos` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `cliente_id` INTEGER NOT NULL,
    `sucursal_id` INTEGER NOT NULL,
    `placa` VARCHAR(52) NULL,
    `tipo` VARCHAR(52) NOT NULL,
    `kilometraje` INTEGER NULL,
    `prox_cambio_aceite` INTEGER NULL,
    `modelo` VARCHAR(52) NULL,
    `anno` INTEGER NULL,
    `descripcion` LONGTEXT NULL,
    `titulo_propiedad` BOOLEAN NULL,
    `rtv` BOOLEAN NULL,
    `marchamo` BOOLEAN NULL,
    `firma_responsable` LONGTEXT NOT NULL,
    `created_by` INTEGER NOT NULL,
    `created_at` DATETIME(0) NOT NULL,
    `estado` VARCHAR(25) NOT NULL,
    `empresa_id` INTEGER NOT NULL DEFAULT 0,
    `tipo_autoria` VARCHAR(52) NOT NULL,
    `division_id` INTEGER NOT NULL DEFAULT 0,
    `contrato_id` INTEGER NOT NULL DEFAULT 0,
    `puesto_id` INTEGER NOT NULL DEFAULT 0,
    `isActive` BOOLEAN NOT NULL DEFAULT true,
    `marca` VARCHAR(52) NOT NULL,
    `updated_at` DATETIME(0) NULL,
    `updated_by` INTEGER NULL,
    `vin` VARCHAR(40) NULL,
    `titulo_propiedad_num` VARCHAR(100) NULL,
    `rtv_num` VARCHAR(100) NULL,
    `marchamo_num` VARCHAR(100) NULL,

    INDEX `c_vehiculos_corporativos_cliente_id_fkey`(`cliente_id`),
    INDEX `c_vehiculos_corporativos_sucursal_id_fkey`(`sucursal_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `e_activo_visitante` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `visitante_id` INTEGER NOT NULL,
    `tipo_id` INTEGER NOT NULL,
    `detalles` LONGTEXT NOT NULL,
    `numero_activo` VARCHAR(50) NULL,
    `nombre` VARCHAR(50) NOT NULL,
    `numero_id` VARCHAR(50) NOT NULL,

    INDEX `FK_BB503B25992BE739`(`visitante_id`),
    INDEX `FK_BB503B25993BE739`(`tipo_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `e_archivos_manual_puesto` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `name` LONGTEXT NOT NULL,
    `type` VARCHAR(25) NOT NULL,
    `extension` VARCHAR(25) NOT NULL,
    `manual_puesto_id` INTEGER NOT NULL,
    `original_name` LONGTEXT NOT NULL,
    `version` INTEGER NOT NULL DEFAULT 1,
    `retirado_en_version` INTEGER NULL,
    `sha256` VARCHAR(64) NULL,

    INDEX `e_archivos_manual_puesto_manual_puesto_id_fkey`(`manual_puesto_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `e_archivos_producto_no_conforme` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `name` LONGTEXT NOT NULL,
    `type` VARCHAR(25) NOT NULL,
    `extension` VARCHAR(25) NOT NULL,
    `pnc_id` INTEGER NOT NULL,
    `original_name` LONGTEXT NOT NULL,

    INDEX `e_archivos_producto_no_conforme_pnc_id_fkey`(`pnc_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `e_capacitacion_empleado` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `capacitacion_id` INTEGER NOT NULL,
    `empleado_id` INTEGER NOT NULL,
    `resultado` VARCHAR(15) NULL,

    INDEX `e_capacitacion_empleado_capacitacion_id_fkey`(`capacitacion_id`),
    INDEX `e_capacitacion_empleado_empleado_id_fkey`(`empleado_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `e_capacitacion_puesto` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `capacitacion_id` INTEGER NOT NULL,
    `puesto_id` INTEGER NOT NULL,
    `resultado` VARCHAR(15) NULL,

    INDEX `e_capacitacion_puesto_capacitacion_id_fkey`(`capacitacion_id`),
    INDEX `e_capacitacion_puesto_puesto_id_fkey`(`puesto_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `e_control_documento_entregado_cliente` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `cliente_id` INTEGER NOT NULL,
    `corpo_id` INTEGER NOT NULL,
    `fecha` DATE NOT NULL,
    `nombre_oficial_entrega` VARCHAR(255) NOT NULL,
    `nombre_oficial_recibe` VARCHAR(255) NOT NULL,
    `tipo_documento` VARCHAR(255) NOT NULL,
    `descripcion` LONGTEXT NOT NULL,
    `firma_representante_cliente` LONGTEXT NULL,
    `firma_responsable` LONGTEXT NOT NULL,
    `empresa_id` INTEGER NOT NULL DEFAULT 0,
    `contrato_id` INTEGER NOT NULL DEFAULT 0,
    `puesto_id` INTEGER NOT NULL DEFAULT 0,
    `isActive` BOOLEAN NOT NULL DEFAULT true,
    `division_id` INTEGER NOT NULL DEFAULT 0,
    `created_at` DATETIME(0) NULL,
    `created_by` INTEGER NULL,
    `updated_at` DATETIME(0) NULL,
    `updated_by` INTEGER NULL,

    INDEX `e_control_documento_entregado_cliente_cliente_id_fkey`(`cliente_id`),
    INDEX `e_control_documento_entregado_cliente_corpo_id_fkey`(`corpo_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `e_empleado_visualizacion_archivos` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `name` LONGTEXT NOT NULL,
    `type` VARCHAR(25) NOT NULL,
    `extension` VARCHAR(25) NOT NULL,
    `visualizacion_id` INTEGER NOT NULL,
    `original_name` LONGTEXT NOT NULL,

    INDEX `e_archivos_empleado_visualizacion_id_fkey`(`visualizacion_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `e_empleado_visualizacion_manual_puesto` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `empleado_id` INTEGER NOT NULL,
    `manual_puesto_id` INTEGER NOT NULL,
    `nombre_empleado` LONGTEXT NOT NULL,
    `firma_empleado` LONGTEXT NOT NULL,
    `firma_empleado_manual` LONGTEXT NULL,
    `created_at` DATETIME(0) NOT NULL,
    `quiz_answear` LONGTEXT NULL,
    `updated_at` DATETIME(0) NOT NULL,
    `approved` BOOLEAN NULL,
    `version` INTEGER NOT NULL DEFAULT 1,
    `sello_version` VARCHAR(64) NULL,
    `nota` DOUBLE NULL,
    `nota_puntos` DOUBLE NULL,
    `nota_total` DOUBLE NULL,
    `nota_minimo` DOUBLE NULL,
    `nota_fecha` DATETIME(0) NULL,
    `nota_calificado_por` INTEGER NULL,

    INDEX `e_empleado_visualizacion_manual_puesto_empleado_id_fkey`(`empleado_id`),
    INDEX `e_empleado_visualizacion_manual_puesto_manual_puesto_id_fkey`(`manual_puesto_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `e_llave` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `cliente_id` INTEGER NOT NULL,
    `corpo_id` INTEGER NOT NULL,
    `puesto_id` INTEGER NOT NULL,
    `lugar_abre` VARCHAR(255) NOT NULL,
    `cantidad_copias` INTEGER NOT NULL,
    `observaciones` LONGTEXT NOT NULL,
    `firma_responsable` LONGTEXT NOT NULL,
    `created_by` INTEGER NOT NULL,
    `created_at` DATETIME(0) NOT NULL,
    `empresa_id` INTEGER NOT NULL DEFAULT 0,
    `division_id` INTEGER NOT NULL DEFAULT 0,
    `isActive` BOOLEAN NOT NULL DEFAULT false,
    `contrato_id` INTEGER NOT NULL DEFAULT 0,
    `numero_llave` VARCHAR(50) NOT NULL DEFAULT '0',
    `updated_at` DATETIME(0) NULL,
    `updated_by` INTEGER NULL,

    INDEX `e_llave_cliente_id_fkey`(`cliente_id`),
    INDEX `e_llave_corpo_id_fkey`(`corpo_id`),
    INDEX `e_llave_puesto_id_fkey`(`puesto_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `e_llave_en_llavero` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `llave_id` INTEGER NOT NULL,
    `llavero_id` INTEGER NOT NULL,

    INDEX `e_llave_en_llavero_llave_id_fkey`(`llave_id`),
    INDEX `e_llave_en_llavero_llavero_id_fkey`(`llavero_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `e_llavero` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `cliente_id` INTEGER NOT NULL,
    `corpo_id` INTEGER NOT NULL,
    `puesto_id` INTEGER NOT NULL,
    `observaciones` LONGTEXT NOT NULL,
    `firma_responsable` LONGTEXT NOT NULL,
    `created_by` INTEGER NOT NULL,
    `created_at` DATETIME(0) NOT NULL,
    `nombre_llavero` VARCHAR(50) NOT NULL,
    `empresa_id` INTEGER NOT NULL DEFAULT 0,
    `division_id` INTEGER NOT NULL DEFAULT 0,
    `contrato_id` INTEGER NOT NULL DEFAULT 0,
    `isActive` BOOLEAN NOT NULL DEFAULT false,
    `numero_llavero` VARCHAR(50) NOT NULL DEFAULT '0',
    `updated_at` DATETIME(0) NULL,
    `updated_by` INTEGER NULL,

    INDEX `e_llavero_cliente_id_fkey`(`cliente_id`),
    INDEX `e_llavero_corpo_id_fkey`(`corpo_id`),
    INDEX `e_llavero_puesto_id_fkey`(`puesto_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `e_manual_puesto` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `title` LONGTEXT NOT NULL,
    `classification` LONGTEXT NULL,
    `description` LONGTEXT NOT NULL,
    `firma` LONGTEXT NOT NULL,
    `puesto_id` INTEGER NOT NULL,
    `created_by` VARCHAR(191) NOT NULL,
    `created_at` DATETIME(0) NOT NULL,
    `updated_at` DATETIME(0) NULL,
    `updated_by` INTEGER NULL,
    `quiz` LONGTEXT NULL,
    `empresa_id` INTEGER NOT NULL,
    `cliente_id` INTEGER NOT NULL,
    `division_id` INTEGER NOT NULL,
    `contrato_id` INTEGER NOT NULL,
    `corpo_id` INTEGER NOT NULL,
    `isActive` BOOLEAN NOT NULL DEFAULT false,
    `version` INTEGER NOT NULL DEFAULT 1,
    `externo_documento_id` VARCHAR(64) NULL,
    `externo_version_id` VARCHAR(64) NULL,
    `sello` VARCHAR(64) NULL,
    `archivo_sha256` VARCHAR(64) NULL,

    UNIQUE INDEX `uq_e_manual_puesto_externo_documento`(`externo_documento_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `e_movimiento_llave` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `llave_id` INTEGER NOT NULL,
    `nombre_persona_recibe` VARCHAR(255) NOT NULL,
    `nombre_persona_entrega` VARCHAR(255) NOT NULL,
    `departamento` VARCHAR(255) NOT NULL,
    `telefono` VARCHAR(20) NOT NULL,
    `fecha` DATE NOT NULL,
    `hora` TIME(0) NOT NULL,
    `firma_entrega` LONGTEXT NULL,
    `firma_recibe` LONGTEXT NULL,
    `firma_responsable` LONGTEXT NOT NULL,
    `llave_devuelta` BOOLEAN NULL,

    INDEX `e_movimiento_llave_llave_id_fkey`(`llave_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `e_movimiento_llavero` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `llavero_id` INTEGER NOT NULL,
    `nombre_persona_recibe` VARCHAR(255) NOT NULL,
    `nombre_persona_entrega` VARCHAR(255) NOT NULL,
    `departamento` VARCHAR(255) NOT NULL,
    `telefono` VARCHAR(20) NOT NULL,
    `fecha` DATE NOT NULL,
    `hora` TIME(0) NOT NULL,
    `firma_entrega` LONGTEXT NULL,
    `firma_recibe` LONGTEXT NULL,
    `firma_responsable` LONGTEXT NOT NULL,

    INDEX `e_movimiento_llavero_llavero_id_fkey`(`llavero_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `e_mutuos_acuerdos` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `cliente_id` INTEGER NOT NULL DEFAULT 0,
    `corpo_id` INTEGER NOT NULL DEFAULT 0,
    `ejecutivo_cuenta` INTEGER NOT NULL,
    `motivo` LONGTEXT NOT NULL,
    `firma_responsable` LONGTEXT NOT NULL,
    `created_at` DATETIME(0) NOT NULL,
    `created_by` INTEGER NOT NULL,
    `firma_ejecutivo_cuenta_digital` LONGTEXT NOT NULL,
    `ausente_acepta` BOOLEAN NOT NULL,
    `empleadoAusente_id` INTEGER NOT NULL,
    `empleadoReemplaza_id` INTEGER NOT NULL,
    `firma_ejecutivo_cuenta_manual` LONGTEXT NULL,
    `marcas_ausente` LONGTEXT NOT NULL,
    `marcas_reemplaza` LONGTEXT NOT NULL,
    `plazaAusente_id` INTEGER NOT NULL,
    `plazaReemplaza_id` INTEGER NOT NULL,
    `reemplaza_acepta` BOOLEAN NOT NULL,
    `cambio_guardia_id` INTEGER NULL,
    `ausente_acepta_at` DATETIME(0) NULL,
    `reemplaza_acepta_at` DATETIME(0) NULL,
    `file_name` VARCHAR(255) NULL,
    `estado` VARCHAR(15) NOT NULL DEFAULT 'pendiente',
    `empresa_id` INTEGER NOT NULL DEFAULT 0,
    `division_id` INTEGER NOT NULL DEFAULT 0,
    `contrato_id` INTEGER NOT NULL DEFAULT 0,
    `puesto_id` INTEGER NOT NULL DEFAULT 0,
    `isActive` BOOLEAN NOT NULL DEFAULT true,
    `firma_ausente_manual` LONGTEXT NULL,
    `firma_reemplaza_manual` LONGTEXT NULL,
    `fecha_ausente` DATETIME(0) NOT NULL,
    `fecha_reemplaza` DATETIME(0) NOT NULL,

    INDEX `e_mutuos_acuerdos_cliente_id_fkey`(`cliente_id`),
    INDEX `e_mutuos_acuerdos_corpo_id_fkey`(`corpo_id`),
    INDEX `e_mutuos_acuerdos_ejecutivo_cuenta_fkey`(`ejecutivo_cuenta`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `e_puestos_manual_puesto` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `manual_puesto_id` INTEGER NOT NULL,
    `puesto_id` INTEGER NOT NULL,

    INDEX `e_puestos_manual_puesto_manual_puesto_id_fkey`(`manual_puesto_id`),
    INDEX `e_puestos_manual_puesto_puesto_id_fkey`(`puesto_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `e_registro_capacitaciones` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `empresa_id` INTEGER NOT NULL,
    `cliente_id` INTEGER NOT NULL,
    `corpo_id` INTEGER NOT NULL,
    `titulo` LONGTEXT NOT NULL,
    `descripcion` LONGTEXT NOT NULL,
    `observaciones` LONGTEXT NOT NULL,
    `nombre_responsable` LONGTEXT NOT NULL,
    `firma_responsable` LONGTEXT NOT NULL,
    `cedula_responsable` VARCHAR(25) NOT NULL,
    `responsable_id` INTEGER NOT NULL,
    `fecha` DATE NOT NULL,
    `file` LONGTEXT NULL,
    `tipo` VARCHAR(15) NOT NULL,
    `division_id` INTEGER NOT NULL DEFAULT 0,
    `contrato_id` INTEGER NOT NULL DEFAULT 0,
    `puesto_id` INTEGER NOT NULL DEFAULT 0,
    `isActive` BOOLEAN NOT NULL DEFAULT true,
    `created_at` DATETIME(0) NULL,
    `created_by` INTEGER NULL,
    `updated_at` DATETIME(0) NULL,
    `updated_by` INTEGER NULL,

    INDEX `e_registro_capacitaciones_cliente_id_fkey`(`cliente_id`),
    INDEX `e_registro_capacitaciones_corpo_id_fkey`(`corpo_id`),
    INDEX `e_registro_capacitaciones_empresa_id_fkey`(`empresa_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `e_registro_entrega_puesto` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `cliente_id` INTEGER NOT NULL,
    `corpo_id` INTEGER NOT NULL,
    `puesto_id` INTEGER NOT NULL,
    `oficial_entrega` VARCHAR(255) NULL,
    `fecha_entrada_entrega` DATE NULL,
    `fecha_salida_entrega` DATE NULL,
    `hora_entrada_entrega` TIME(0) NULL,
    `hora_salida_entrega` TIME(0) NULL,
    `turno_entrega` VARCHAR(55) NULL,
    `marca_entrega_id` INTEGER NULL,
    `oficial_recibe` VARCHAR(255) NOT NULL,
    `fecha_entrada_recibe` DATE NOT NULL,
    `fecha_salida_recibe` DATE NOT NULL,
    `hora_entrada_recibe` TIME(0) NOT NULL,
    `hora_salida_recibe` TIME(0) NOT NULL,
    `turno_recibe` VARCHAR(55) NOT NULL,
    `marca_recibe_id` INTEGER NULL,
    `articulos_puesto` LONGTEXT NOT NULL,
    `observaciones` LONGTEXT NOT NULL,
    `firma_responsable` LONGTEXT NOT NULL,
    `created_at` DATETIME(0) NOT NULL,
    `created_by` INTEGER NOT NULL,
    `firma_entrega` LONGTEXT NULL,
    `firma_recibe` LONGTEXT NOT NULL,
    `image_delivery` LONGTEXT NULL,
    `image_receives` LONGTEXT NULL,
    `updated_at` DATETIME(0) NULL,
    `updated_by` INTEGER NULL,
    `empresa_id` INTEGER NULL,
    `contrato_id` INTEGER NULL,
    `division_id` INTEGER NULL,

    INDEX `e_registro_entrega_puesto_cliente_id_fkey`(`cliente_id`),
    INDEX `e_registro_entrega_puesto_corpo_id_fkey`(`corpo_id`),
    INDEX `e_registro_entrega_puesto_puesto_id_fkey`(`puesto_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `e_registro_personas` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `cliente_id` INTEGER NOT NULL,
    `corpo_id` INTEGER NOT NULL,
    `puesto_id` INTEGER NOT NULL,
    `nombre` VARCHAR(75) NOT NULL,
    `cedula` VARCHAR(30) NOT NULL,
    `hora_entrada` DATETIME(0) NOT NULL,
    `hora_salida` DATETIME(0) NULL,
    `razon_visita` VARCHAR(75) NOT NULL,
    `responsable_id` INTEGER NOT NULL,
    `es_funcionario` BOOLEAN NOT NULL,
    `observaciones` VARCHAR(255) NULL,
    `tipo_accion` VARCHAR(15) NULL,
    `created_at` DATETIME(0) NOT NULL,
    `updated_at` DATETIME(0) NOT NULL,
    `foto_cedula` LONGTEXT NULL,
    `pers_autoriza_salida` VARCHAR(255) NULL,
    `dep_pers_visita` VARCHAR(75) NULL,
    `empresa_id` INTEGER NOT NULL,
    `division_id` INTEGER NOT NULL,
    `contrato_id` INTEGER NOT NULL,
    `isActive` BOOLEAN NOT NULL DEFAULT true,
    `firma_visitante` LONGTEXT NULL,
    `puesto_salida_id` INTEGER NULL,
    `created_by` INTEGER NULL,
    `updated_by` INTEGER NULL,

    INDEX `FK_BB503B25992BE730`(`responsable_id`),
    INDEX `FK_BB603B25953BE730`(`cliente_id`),
    INDEX `FK_BB703B25954BE730`(`corpo_id`),
    INDEX `FK_BB803B25955BE730`(`puesto_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `e_registro_vehiculos` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `cliente_id` INTEGER NOT NULL,
    `corpo_id` INTEGER NOT NULL,
    `puesto_id` INTEGER NOT NULL,
    `tipo` VARCHAR(20) NOT NULL,
    `placa` VARCHAR(30) NOT NULL,
    `nombre` VARCHAR(75) NOT NULL,
    `cedula` VARCHAR(30) NOT NULL,
    `hora_entrada` DATETIME(0) NOT NULL,
    `hora_salida` DATETIME(0) NULL,
    `razon_visita` LONGTEXT NOT NULL,
    `responsable_id` INTEGER NOT NULL,
    `created_at` DATETIME(0) NOT NULL,
    `updated_at` DATETIME(0) NOT NULL,
    `file_name` LONGTEXT NULL,
    `departamento_visita` VARCHAR(255) NULL,
    `persona_visita` VARCHAR(255) NULL,
    `empresa_id` INTEGER NOT NULL DEFAULT 0,
    `division_id` INTEGER NOT NULL DEFAULT 0,
    `contrato_id` INTEGER NOT NULL DEFAULT 0,
    `isActive` BOOLEAN NOT NULL DEFAULT true,
    `puesto_salida_id` INTEGER NULL,
    `created_by` INTEGER NULL,
    `updated_by` INTEGER NULL,

    INDEX `FK_BB503B25952BE730`(`responsable_id`),
    INDEX `FK_BB503B25953BE730`(`cliente_id`),
    INDEX `FK_BB503B25954BE730`(`corpo_id`),
    INDEX `FK_BB503B25955BE730`(`puesto_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `e_tipo_documento` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `nombre` VARCHAR(255) NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `n_clasificacion_incidente` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `nombre` VARCHAR(255) NOT NULL,

    UNIQUE INDEX `UNIQ_92DE8E473A988126`(`nombre`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `n_novedades_categoria` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `nombre` VARCHAR(191) NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `n_tipo_activo_visitas` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `nombre` VARCHAR(255) NOT NULL,

    UNIQUE INDEX `UNIQ_92DE8E473A989126`(`nombre`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `n_tipo_mantenimiento_articulo` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `articulo_id` INTEGER NOT NULL,
    `nombre` VARCHAR(255) NOT NULL,

    INDEX `n_tipo_mantenimiento_articulo_articulo_id_fkey`(`articulo_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `refresh_token` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `token` VARCHAR(64) NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `expiresAt` DATETIME(3) NOT NULL,
    `revoked` BOOLEAN NOT NULL DEFAULT false,
    `empleadoId` INTEGER NOT NULL,
    `sessionId` VARCHAR(36) NOT NULL,
    `device` LONGTEXT NULL,
    `created_by` INTEGER NULL,
    `updated_at` DATETIME(0) NULL,
    `updated_by` INTEGER NULL,
    `empresa_id` INTEGER NULL,
    `cliente_id` INTEGER NULL,
    `division_id` INTEGER NULL,
    `contrato_id` INTEGER NULL,
    `corpo_id` INTEGER NULL,
    `puesto_id` INTEGER NULL,

    UNIQUE INDEX `refresh_token_token_key`(`token`),
    INDEX `refresh_token_empleadoId_idx`(`empleadoId`),
    INDEX `refresh_token_createdAt_idx`(`createdAt`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_imagenes_registro_induccion_general` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `name` LONGTEXT NOT NULL,
    `registro_id` INTEGER NOT NULL,

    INDEX `c_imagenes_registro_induccion_general_id_fkey`(`registro_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_tipos_producto_no_conforme` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `nombre` VARCHAR(255) NOT NULL,

    UNIQUE INDEX `UNIQ_92DE8E473A988126`(`nombre`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `e_actividades` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `nombre_actividad` VARCHAR(255) NOT NULL,
    `fecha_inicio` DATE NOT NULL,
    `frecuencia` LONGTEXT NOT NULL,
    `tipo_turno` VARCHAR(10) NULL DEFAULT 'D',
    `es_revision_equipo` BOOLEAN NOT NULL,
    `tipo_formulario` VARCHAR(40) NULL,
    `descripcion_actividad` LONGTEXT NOT NULL,
    `firma_responsable` LONGTEXT NOT NULL,
    `fecha_fin` DATE NULL,
    `created_at` DATETIME(0) NULL,
    `created_by` INTEGER NULL,
    `updated_at` DATETIME(0) NULL,
    `updated_by` INTEGER NULL,
    `empresa_id` INTEGER NULL,
    `cliente_id` INTEGER NULL,
    `division_id` INTEGER NULL,
    `contrato_id` INTEGER NULL,
    `corpo_id` INTEGER NULL,
    `puesto_id` INTEGER NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_actividades_tipo_turno` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `actividad_id` INTEGER NOT NULL,
    `tipo_turno` VARCHAR(1) NOT NULL,

    INDEX `c_actividades_tipo_turno_tipo_turno_idx`(`tipo_turno`),
    UNIQUE INDEX `c_actividades_tipo_turno_actividad_id_tipo_turno_key`(`actividad_id`, `tipo_turno`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `e_actividades_puesto` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `actividad_id` INTEGER NOT NULL,
    `puesto_id` INTEGER NOT NULL,

    INDEX `e_actividad_id_fkey`(`actividad_id`),
    INDEX `e_actividad_puesto_id_fkey`(`puesto_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `e_actividades_puesto_plaza` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `actividad_puesto_id` INTEGER NOT NULL,
    `plaza_id` INTEGER NOT NULL,
    `bitacora` LONGTEXT NOT NULL,
    `file_name` LONGTEXT NULL,
    `articles` LONGTEXT NULL,
    `created_at` DATETIME(3) NOT NULL,
    `updated_at` DATETIME(3) NOT NULL,
    `marcada` BOOLEAN NOT NULL DEFAULT false,
    `marca_id` INTEGER NULL,
    `marcada_por` INTEGER NULL,
    `marcada_at` DATETIME(3) NULL,
    `registro_tabla` VARCHAR(64) NULL,
    `registro_id` INTEGER NULL,

    INDEX `e_actividad_actividad_puesto_id_fkey`(`actividad_puesto_id`),
    INDEX `e_actividad_puesto_plaza_id_fkey`(`plaza_id`),
    INDEX `e_actividades_puesto_plaza_marca_id_idx`(`marca_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_imagenes_checklist_supervision` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `name` LONGTEXT NOT NULL,
    `checklist_id` INTEGER NOT NULL,
    `original_name` LONGTEXT NOT NULL,

    INDEX `c_imagenes_checklist_supervision_id_fkey`(`checklist_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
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

-- CreateTable
CREATE TABLE `c_imagenes_puesto_notas` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `name` LONGTEXT NOT NULL,
    `nota_id` INTEGER NOT NULL,

    INDEX `c_imagenes_puesto_notas_id_fkey`(`nota_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_archivos_solicitud_permiso` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `name` LONGTEXT NOT NULL,
    `type` VARCHAR(25) NOT NULL,
    `extension` VARCHAR(25) NOT NULL,
    `solicitud_id` INTEGER NOT NULL,
    `original_name` LONGTEXT NOT NULL,
    `is_main` BOOLEAN NOT NULL DEFAULT false,

    INDEX `e_archivos_solicitud_permiso_id_fkey`(`solicitud_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_archivos_adjuntos_capacitaciones` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `name` LONGTEXT NOT NULL,
    `original_name` LONGTEXT NOT NULL,
    `type` VARCHAR(25) NOT NULL,
    `extension` VARCHAR(25) NOT NULL,
    `capacitacion_id` INTEGER NOT NULL,

    INDEX `c_archivos_adjuntos_capacitaciones_fkey`(`capacitacion_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_imagenes_boleta_apreciacion_vulnerabilidad` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `name` LONGTEXT NOT NULL,
    `boleta_id` INTEGER NOT NULL,
    `original_name` LONGTEXT NOT NULL,

    INDEX `c_imagenes_boleta_apreciacion_vulnerabilidad_id_fkey`(`boleta_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `e_reportes_mobile` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `nombre` LONGTEXT NOT NULL,
    `numero` VARCHAR(100) NOT NULL,
    `nomenclatura` VARCHAR(100) NOT NULL,
    `descripcion` LONGTEXT NULL,
    `modulo` VARCHAR(100) NOT NULL,
    `tipo_reporte` VARCHAR(15) NOT NULL,
    `created_by` INTEGER NOT NULL,
    `estado` VARCHAR(15) NOT NULL,
    `filters` LONGTEXT NOT NULL,
    `order_by` LONGTEXT NOT NULL,
    `firma_responsable` LONGTEXT NOT NULL,
    `created_at` DATETIME(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
    `attemps` INTEGER NULL,
    `max_attempts` INTEGER NULL,
    `started_at` DATETIME(0) NULL,
    `finished_at` DATETIME(0) NULL,
    `locked_at` DATETIME(0) NULL,
    `locked_by` VARCHAR(55) NULL,
    `error_message` LONGTEXT NULL,
    `progress` INTEGER NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `n_tipo_entrega` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `nombre` LONGTEXT NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_control_asistencia_empleado_firmas` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `control_id` INTEGER NOT NULL,
    `empleado_id` INTEGER NOT NULL,
    `firma` LONGTEXT NOT NULL,

    INDEX `idx_control_id`(`control_id`),
    INDEX `idx_empleado_id`(`empleado_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `n_tipo_cliente_quejas` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `nombre` LONGTEXT NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `n_tipo_quejas` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `nombre` LONGTEXT NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_ubicacion_puesto_registro_cambios` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `puesto_id` INTEGER NOT NULL,
    `latitud_anterior` VARCHAR(255) NULL,
    `longitud_anterior` VARCHAR(255) NULL,
    `latitud_nueva` VARCHAR(255) NULL,
    `longitud_nueva` VARCHAR(255) NULL,
    `created_at` DATETIME(0) NOT NULL,
    `created_by` INTEGER NOT NULL,
    `updated_at` DATETIME(0) NULL,
    `updated_by` INTEGER NULL,
    `empresa_id` INTEGER NULL,
    `cliente_id` INTEGER NULL,
    `division_id` INTEGER NULL,
    `contrato_id` INTEGER NULL,
    `corpo_id` INTEGER NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_login_marca_almuerzo` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `nombre_empleado` VARCHAR(255) NOT NULL,
    `cedula_empleado` VARCHAR(25) NOT NULL,
    `fecha_hora` DATETIME(0) NOT NULL,
    `device` LONGTEXT NOT NULL,
    `lat` VARCHAR(255) NULL,
    `lng` VARCHAR(255) NULL,
    `puesto_id` INTEGER NULL,
    `marca_id` INTEGER NULL,
    `marca_entrada_teorica` DATETIME(0) NULL,
    `marca_entrada_real` DATETIME(0) NULL,
    `marca_salida_teorica` DATETIME(0) NULL,
    `marca_salida_real` DATETIME(0) NULL,
    `hora_inicio_almuerzo` DATETIME(0) NULL,
    `hora_fin_almuerzo` DATETIME(0) NULL,
    `session_id` VARCHAR(255) NOT NULL,
    `created_at` DATETIME(0) NULL,
    `created_by` INTEGER NULL,
    `updated_at` DATETIME(0) NULL,
    `updated_by` INTEGER NULL,
    `empresa_id` INTEGER NULL,
    `cliente_id` INTEGER NULL,
    `division_id` INTEGER NULL,
    `contrato_id` INTEGER NULL,
    `corpo_id` INTEGER NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `n_ejecutivo_cuenta_coordinador` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `ejecutivo_cuenta_id` INTEGER NOT NULL,
    `coordinador_id` INTEGER NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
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

    INDEX `n_frecuencia_supervision_activo_idx`(`activo`),
    UNIQUE INDEX `n_frecuencia_supervision_nivel_referencia_id_key`(`nivel`, `referencia_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `n_mobile_variables` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `variable_name` VARCHAR(100) NOT NULL,
    `slug` VARCHAR(100) NOT NULL,
    `created_at` DATETIME(0) NOT NULL,
    `updated_at` DATETIME(0) NOT NULL,
    `variable_value` LONGTEXT NOT NULL,
    `variable_type` VARCHAR(50) NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `a_mobile_token_for_planillas` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `empleado_id` INTEGER NOT NULL,
    `token` LONGTEXT NOT NULL,
    `created_at` DATETIME(0) NOT NULL,
    `expires_at` DATETIME(0) NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_empleado_firma_digital` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `firma` LONGTEXT NOT NULL,
    `empleado_id` INTEGER NOT NULL,
    `created_at` DATETIME(0) NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_empleado_razon_ausencia` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `marca_id` INTEGER NOT NULL,
    `empleado_id` INTEGER NOT NULL,
    `razon` LONGTEXT NOT NULL,
    `created_at` DATE NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `a_mobile_fcm_device` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `empleado_id` INTEGER NOT NULL,
    `plaza_id` INTEGER NULL,
    `token` VARCHAR(512) NOT NULL,
    `platform` VARCHAR(20) NOT NULL,
    `device_id` VARCHAR(255) NULL,
    `app_version` VARCHAR(50) NULL,
    `app_variant` VARCHAR(20) NULL,
    `activo` BOOLEAN NOT NULL DEFAULT true,
    `created_at` DATETIME(0) NOT NULL,
    `updated_at` DATETIME(0) NOT NULL,

    UNIQUE INDEX `uniq_a_mobile_fcm_device_token`(`token`),
    INDEX `idx_a_mobile_fcm_device_activo`(`activo`),
    INDEX `idx_a_mobile_fcm_device_empleado`(`empleado_id`),
    INDEX `idx_a_mobile_fcm_device_empleado_plaza`(`empleado_id`, `plaza_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `n_app_module_visibility` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `module_name` VARCHAR(50) NOT NULL,
    `real_name` VARCHAR(255) NULL,
    `is_visible` BOOLEAN NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `n_employees_superadmin` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `employee_cedula` VARCHAR(50) NOT NULL,
    `created_at` TIMESTAMP(0) NULL DEFAULT CURRENT_TIMESTAMP(0),

    UNIQUE INDEX `employee_cedula`(`employee_cedula`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `e_reportes_puesto` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `nombre` LONGTEXT NOT NULL,
    `numero` VARCHAR(100) NOT NULL,
    `nomenclatura` VARCHAR(100) NOT NULL,
    `descripcion` LONGTEXT NULL,
    `puesto_id` INTEGER NOT NULL,
    `filters` LONGTEXT NOT NULL,
    `firma_responsable` LONGTEXT NOT NULL,
    `created_at` DATETIME(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
    `created_by` INTEGER NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `e_reportes_puesto_list` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `reporte_puesto_id` INTEGER NOT NULL,
    `reporte_id` INTEGER NOT NULL,

    INDEX `fk_reporte`(`reporte_id`),
    INDEX `fk_reporte_puesto`(`reporte_puesto_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `error_logs` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `endpoint` VARCHAR(255) NOT NULL,
    `method` VARCHAR(10) NOT NULL,
    `status_code` INTEGER NULL,
    `message` LONGTEXT NOT NULL,
    `stack` LONGTEXT NULL,
    `user_id` INTEGER NULL,
    `created_at` DATETIME(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `n_manual_classification` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `nombre` LONGTEXT NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `n_reportes_control_versiones` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `report_original_name` LONGTEXT NOT NULL,
    `module` VARCHAR(100) NOT NULL,
    `title` VARCHAR(50) NULL,
    `version` INTEGER NULL,
    `approve_date` DATE NULL,
    `department` LONGTEXT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `e_empleados_manual_puesto` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `manual_puesto_id` INTEGER NOT NULL,
    `empleado_id` INTEGER NOT NULL,
    `created_at` DATETIME(0) NULL,
    `entregado_en` DATETIME(0) NULL,
    `version` INTEGER NOT NULL DEFAULT 1,
    `origen` VARCHAR(20) NULL,

    INDEX `e_empleados_manual_puesto_empleado_id_fkey`(`empleado_id`),
    INDEX `e_empleados_manual_puesto_manual_puesto_id_fkey`(`manual_puesto_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_capacitadores_induccion_general` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `registro_id` INTEGER NOT NULL,
    `id_local` LONGTEXT NOT NULL,
    `nombre` LONGTEXT NOT NULL,
    `cedula` VARCHAR(15) NOT NULL,
    `firma` LONGTEXT NOT NULL,

    INDEX `c_capacitadores_induccion_general_registro_id_fkey`(`registro_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_colaboradores_induccion_general` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `registro_id` INTEGER NOT NULL,
    `id_local` LONGTEXT NOT NULL,
    `nombre` LONGTEXT NOT NULL,
    `cedula` VARCHAR(15) NOT NULL,
    `puesto_text` LONGTEXT NULL,
    `puesto_id` INTEGER NULL,
    `firma` LONGTEXT NOT NULL,

    INDEX `c_colaboradores_induccion_general_registro_id_fkey`(`registro_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_participantes_induccion_recorrido` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `registro_id` INTEGER NOT NULL,
    `nombre_completo` LONGTEXT NOT NULL,
    `cedula` VARCHAR(15) NOT NULL,
    `firma` LONGTEXT NOT NULL,

    INDEX `c_participantes_induccion_recorrido_registro_id_fkey`(`registro_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_evidencia_registro` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `tabla` VARCHAR(80) NOT NULL,
    `registro_id` INTEGER NOT NULL,
    `accion` VARCHAR(10) NOT NULL,
    `dispositivo_id` VARCHAR(64) NULL,
    `latitud` VARCHAR(24) NULL,
    `longitud` VARCHAR(24) NULL,
    `ubicacion_origen` VARCHAR(12) NOT NULL,
    `capturado_en` DATETIME(0) NOT NULL,
    `cedula` VARCHAR(30) NULL,
    `usuario_id` INTEGER NULL,
    `sesion_id` VARCHAR(64) NULL,
    `firma` VARCHAR(128) NOT NULL,
    `sello` VARCHAR(64) NULL,
    `firma_version` SMALLINT NOT NULL,
    `firma_kid` VARCHAR(20) NULL,
    `creado` DATETIME(0) NOT NULL,

    INDEX `c_evidencia_registro_tabla_registro_idx`(`tabla`, `registro_id`),
    INDEX `c_evidencia_registro_usuario_idx`(`usuario_id`),
    INDEX `c_evidencia_registro_dispositivo_idx`(`dispositivo_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `c_clave_idempotencia` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `clave_hash` VARCHAR(64) NOT NULL,
    `ambito` VARCHAR(120) NOT NULL,
    `recurso` VARCHAR(80) NOT NULL,
    `actor_id` INTEGER NULL,
    `estado` VARCHAR(12) NOT NULL,
    `http_status` SMALLINT NULL,
    `respuesta` LONGTEXT NULL,
    `creado` DATETIME(0) NOT NULL,
    `expira` DATETIME(0) NOT NULL,

    UNIQUE INDEX `c_clave_idempotencia_clave_hash_key`(`clave_hash`),
    INDEX `c_clave_idempotencia_expira_idx`(`expira`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `e_manual_puesto_version` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `manual_puesto_id` INTEGER NOT NULL,
    `version` INTEGER NOT NULL,
    `title` LONGTEXT NOT NULL,
    `description` LONGTEXT NOT NULL,
    `classification` LONGTEXT NULL,
    `quiz` LONGTEXT NULL,
    `externo_version_id` VARCHAR(64) NULL,
    `sello` VARCHAR(64) NULL,
    `archivo_sha256` VARCHAR(64) NULL,
    `publicado_por` VARCHAR(190) NULL,
    `publicado_en` DATETIME(0) NOT NULL,

    UNIQUE INDEX `uq_e_manual_puesto_version`(`manual_puesto_id`, `version`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `e_documento_asignacion` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `manual_puesto_id` INTEGER NOT NULL,
    `externo_envio_id` VARCHAR(64) NULL,
    `audience` VARCHAR(20) NOT NULL,
    `scope` LONGTEXT NULL,
    `vigente` BOOLEAN NOT NULL DEFAULT true,
    `solicitado_por` VARCHAR(190) NULL,
    `creado_en` DATETIME(0) NOT NULL,
    `terminado_en` DATETIME(0) NULL,
    `terminado_por` VARCHAR(190) NULL,

    UNIQUE INDEX `uq_e_documento_asignacion_externo`(`externo_envio_id`),
    INDEX `e_documento_asignacion_manual_idx`(`manual_puesto_id`),
    INDEX `e_documento_asignacion_vigente_idx`(`vigente`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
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
    `updated_at` DATETIME(0) NULL,
    `updated_by` INTEGER NULL,

    INDEX `c_solicitud_vacaciones_empleado_id_fkey`(`empleado_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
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

-- AddForeignKey
ALTER TABLE `c_imagenes_agenda_minuta` ADD CONSTRAINT `fk_agenda_minuta` FOREIGN KEY (`agenda_id`) REFERENCES `c_agenda_minuta`(`id`) ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `c_anexos_quejas` ADD CONSTRAINT `c_anexos_quejas_queja_id_fkey` FOREIGN KEY (`queja_id`) REFERENCES `c_maestro_quejas`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `c_archivos_adjuntos_articulo_mantenimiento` ADD CONSTRAINT `c_archivos_adjuntos_articulo_mantenimiento_activo_mantenimi_fkey` FOREIGN KEY (`activo_mantenimiento_id`) REFERENCES `c_articulo_mantenimiento`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `c_archivos_aporte_incidente` ADD CONSTRAINT `c_archivos_aporte_incidente_contribucion_id_fkey` FOREIGN KEY (`contribucion_id`) REFERENCES `c_contribucion_incidente`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `c_archivos_incidente` ADD CONSTRAINT `c_archivos_incidente_incidente_id_fkey` FOREIGN KEY (`incidente_id`) REFERENCES `c_incidente`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `c_contribucion_incidente` ADD CONSTRAINT `c_contribucion_incidente_incidente_id_fkey` FOREIGN KEY (`incidente_id`) REFERENCES `c_incidente`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `c_empleado_notification` ADD CONSTRAINT `c_empleado_notification_notificationId_fkey` FOREIGN KEY (`notificationId`) REFERENCES `c_notifications`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `c_imagenes_acta_entrega_producto` ADD CONSTRAINT `c_imagenes_acta_entrega_producto_acta_id_fkey` FOREIGN KEY (`acta_id`) REFERENCES `c_acta_entre_producto`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `c_imagenes_apertura_cierre_puesto` ADD CONSTRAINT `c_imagenes_apertura_cierre_puesto_apetura_cierre_id_fkey` FOREIGN KEY (`apetura_cierre_id`) REFERENCES `c_apertura_cierre_puesto`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `c_imagenes_control_asistencia` ADD CONSTRAINT `c_imagenes_control_asistencia_control_id_fkey` FOREIGN KEY (`control_id`) REFERENCES `c_control_asistencia`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `c_imagenes_vehiculos_corporativos` ADD CONSTRAINT `c_imagenes_vehiculos_corporativos_vehiculo_id_fkey` FOREIGN KEY (`vehiculo_id`) REFERENCES `c_vehiculos_corporativos`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `c_incidente` ADD CONSTRAINT `c_incidente_clasificacion_fkey` FOREIGN KEY (`clasificacion`) REFERENCES `n_clasificacion_incidente`(`id`) ON DELETE NO ACTION ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `c_mantenimiento_vehiculos_corporativos` ADD CONSTRAINT `c_mantenimiento_vehiculos_corporativos_vehiculo_id_fkey` FOREIGN KEY (`vehiculo_id`) REFERENCES `c_vehiculos_corporativos`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `c_plaza_notification` ADD CONSTRAINT `c_plaza_notification_notificationId_fkey` FOREIGN KEY (`notificationId`) REFERENCES `c_notifications`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `c_usos_vehiculos_corporativos` ADD CONSTRAINT `c_usos_vehiculos_corporativos_vehiculo_id_fkey` FOREIGN KEY (`vehiculo_id`) REFERENCES `c_vehiculos_corporativos`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `e_activo_visitante` ADD CONSTRAINT `FK_BB503B25992BE739` FOREIGN KEY (`visitante_id`) REFERENCES `e_registro_personas`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `e_activo_visitante` ADD CONSTRAINT `FK_BB503B25993BE739` FOREIGN KEY (`tipo_id`) REFERENCES `n_tipo_activo_visitas`(`id`) ON DELETE NO ACTION ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `e_archivos_manual_puesto` ADD CONSTRAINT `e_archivos_manual_puesto_manual_puesto_id_fkey` FOREIGN KEY (`manual_puesto_id`) REFERENCES `e_manual_puesto`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `e_archivos_producto_no_conforme` ADD CONSTRAINT `e_archivos_producto_no_conforme_pnc_id_fkey` FOREIGN KEY (`pnc_id`) REFERENCES `c_producto_no_conforme`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `e_capacitacion_empleado` ADD CONSTRAINT `e_capacitacion_empleado_capacitacion_id_fkey` FOREIGN KEY (`capacitacion_id`) REFERENCES `e_registro_capacitaciones`(`id`) ON DELETE NO ACTION ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `e_capacitacion_puesto` ADD CONSTRAINT `e_capacitacion_puesto_capacitacion_id_fkey` FOREIGN KEY (`capacitacion_id`) REFERENCES `e_registro_capacitaciones`(`id`) ON DELETE NO ACTION ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `e_empleado_visualizacion_archivos` ADD CONSTRAINT `e_empleado_visualizacion_archivos_visualizacion_id_fkey` FOREIGN KEY (`visualizacion_id`) REFERENCES `e_empleado_visualizacion_manual_puesto`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `e_empleado_visualizacion_manual_puesto` ADD CONSTRAINT `e_empleado_visualizacion_manual_puesto_manual_puesto_id_fkey` FOREIGN KEY (`manual_puesto_id`) REFERENCES `e_manual_puesto`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `e_llave_en_llavero` ADD CONSTRAINT `e_llave_en_llavero_llave_id_fkey` FOREIGN KEY (`llave_id`) REFERENCES `e_llave`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `e_llave_en_llavero` ADD CONSTRAINT `e_llave_en_llavero_llavero_id_fkey` FOREIGN KEY (`llavero_id`) REFERENCES `e_llavero`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `e_movimiento_llave` ADD CONSTRAINT `e_movimiento_llave_llave_id_fkey` FOREIGN KEY (`llave_id`) REFERENCES `e_llave`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `e_movimiento_llavero` ADD CONSTRAINT `e_movimiento_llavero_llavero_id_fkey` FOREIGN KEY (`llavero_id`) REFERENCES `e_llavero`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `e_puestos_manual_puesto` ADD CONSTRAINT `e_puestos_manual_puesto_manual_puesto_id_fkey` FOREIGN KEY (`manual_puesto_id`) REFERENCES `e_manual_puesto`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `c_imagenes_registro_induccion_general` ADD CONSTRAINT `c_imagenes_registro_induccion_general_registro_id_fkey` FOREIGN KEY (`registro_id`) REFERENCES `c_registro_induccion_general`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `c_actividades_tipo_turno` ADD CONSTRAINT `c_actividades_tipo_turno_actividad_id_fkey` FOREIGN KEY (`actividad_id`) REFERENCES `e_actividades`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `e_actividades_puesto` ADD CONSTRAINT `e_actividades_puesto_actividad_id_fkey` FOREIGN KEY (`actividad_id`) REFERENCES `e_actividades`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `e_actividades_puesto_plaza` ADD CONSTRAINT `e_actividades_puesto_plaza_actividad_puesto_id_fkey` FOREIGN KEY (`actividad_puesto_id`) REFERENCES `e_actividades_puesto`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `c_imagenes_checklist_supervision` ADD CONSTRAINT `c_imagenes_checklist_supervision_checklist_id_fkey` FOREIGN KEY (`checklist_id`) REFERENCES `c_checklist_supervision`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `c_archivos_checklist_supervision` ADD CONSTRAINT `c_archivos_checklist_supervision_checklist_id_fkey` FOREIGN KEY (`checklist_id`) REFERENCES `c_checklist_supervision`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `c_imagenes_puesto_notas` ADD CONSTRAINT `c_imagenes_puesto_notas_nota_id_fkey` FOREIGN KEY (`nota_id`) REFERENCES `c_puesto_notas`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `c_archivos_solicitud_permiso` ADD CONSTRAINT `c_archivos_solicitud_permiso_solicitud_id_fkey` FOREIGN KEY (`solicitud_id`) REFERENCES `c_solicitud_permiso`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `c_archivos_adjuntos_capacitaciones` ADD CONSTRAINT `fk_capacitaciones` FOREIGN KEY (`capacitacion_id`) REFERENCES `e_registro_capacitaciones`(`id`) ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `c_imagenes_boleta_apreciacion_vulnerabilidad` ADD CONSTRAINT `fk_boleta_apreciacion_vulnerabilidad` FOREIGN KEY (`boleta_id`) REFERENCES `c_boleta_apreciacion_vulnerabilidad`(`id`) ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `c_control_asistencia_empleado_firmas` ADD CONSTRAINT `fk_control_asistencia` FOREIGN KEY (`control_id`) REFERENCES `c_control_asistencia`(`id`) ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `e_reportes_puesto_list` ADD CONSTRAINT `fk_reporte` FOREIGN KEY (`reporte_id`) REFERENCES `e_reportes_mobile`(`id`) ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `e_reportes_puesto_list` ADD CONSTRAINT `fk_reporte_puesto` FOREIGN KEY (`reporte_puesto_id`) REFERENCES `e_reportes_puesto`(`id`) ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `e_empleados_manual_puesto` ADD CONSTRAINT `e_empleados_manual_puesto_manual_puesto_id_fkey` FOREIGN KEY (`manual_puesto_id`) REFERENCES `e_manual_puesto`(`id`) ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `c_capacitadores_induccion_general` ADD CONSTRAINT `c_capacitadores_induccion_general_registro_id_fkey` FOREIGN KEY (`registro_id`) REFERENCES `c_registro_induccion_general`(`id`) ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `c_colaboradores_induccion_general` ADD CONSTRAINT `c_colaboradores_induccion_general_registro_id_fkey` FOREIGN KEY (`registro_id`) REFERENCES `c_registro_induccion_general`(`id`) ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `c_participantes_induccion_recorrido` ADD CONSTRAINT `c_participantes_induccion_recorrido_registro_id_fkey` FOREIGN KEY (`registro_id`) REFERENCES `c_registro_induccion_recorrido`(`id`) ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `c_archivos_solicitud_vacaciones` ADD CONSTRAINT `c_archivos_solicitud_vacaciones_solicitud_id_fkey` FOREIGN KEY (`solicitud_id`) REFERENCES `c_solicitud_vacaciones`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

