-- T-RINDE — Esquema limpio de base de datos (solo DDL, sin datos reales)

-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--

-- ------------------------------------------------------
-- Server version	5.5.5-10.4.32-MariaDB-1:10.4.32+maria~ubu2004

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `adjunto_caja_chica`
--

DROP TABLE IF EXISTS `adjunto_caja_chica`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `adjunto_caja_chica` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `caja_chica_id` int(11) NOT NULL,
  `nombre_archivo` varchar(150) NOT NULL,
  `ruta` varchar(300) NOT NULL,
  `subido_por` int(11) NOT NULL,
  `fecha_subida` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `caja_chica_id` (`caja_chica_id`),
  KEY `subido_por` (`subido_por`),
  CONSTRAINT `adjunto_caja_chica_ibfk_1` FOREIGN KEY (`caja_chica_id`) REFERENCES `caja_chica` (`id`),
  CONSTRAINT `adjunto_caja_chica_ibfk_3` FOREIGN KEY (`subido_por`) REFERENCES `usuario` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `adjunto_documento_contable`
--

DROP TABLE IF EXISTS `adjunto_documento_contable`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `adjunto_documento_contable` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `documento_contable_id` int(11) NOT NULL,
  `detalle_id` int(11) DEFAULT NULL,
  `tipo_archivo` enum('EVIDENCIA','XML') NOT NULL DEFAULT 'EVIDENCIA',
  `nombre_archivo` varchar(150) NOT NULL,
  `ruta` varchar(300) NOT NULL,
  `subido_por` int(11) NOT NULL,
  `fecha_subida` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `documento_contable_id` (`documento_contable_id`),
  KEY `subido_por` (`subido_por`),
  KEY `idx_adj_contable_detalle_tipo` (`detalle_id`,`tipo_archivo`),
  CONSTRAINT `adjunto_documento_contable_ibfk_1` FOREIGN KEY (`documento_contable_id`) REFERENCES `documento_contable` (`id`),
  CONSTRAINT `adjunto_documento_contable_ibfk_2` FOREIGN KEY (`detalle_id`) REFERENCES `documento_contable_detalle` (`id`) ON DELETE SET NULL,
  CONSTRAINT `adjunto_documento_contable_ibfk_3` FOREIGN KEY (`subido_por`) REFERENCES `usuario` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `adjunto_documento_no_contable`
--

DROP TABLE IF EXISTS `adjunto_documento_no_contable`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `adjunto_documento_no_contable` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `documento_no_contable_id` int(11) NOT NULL,
  `detalle_id` int(11) DEFAULT NULL,
  `tipo_archivo` enum('EVIDENCIA','XML') NOT NULL DEFAULT 'EVIDENCIA',
  `nombre_archivo` varchar(150) NOT NULL,
  `ruta` varchar(300) NOT NULL,
  `subido_por` int(11) NOT NULL,
  `fecha_subida` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `documento_no_contable_id` (`documento_no_contable_id`),
  KEY `subido_por` (`subido_por`),
  KEY `idx_adj_no_contable_detalle_tipo` (`detalle_id`,`tipo_archivo`),
  CONSTRAINT `adjunto_documento_no_contable_ibfk_1` FOREIGN KEY (`documento_no_contable_id`) REFERENCES `documento_no_contable` (`id`),
  CONSTRAINT `adjunto_documento_no_contable_ibfk_2` FOREIGN KEY (`detalle_id`) REFERENCES `documento_no_contable_detalle` (`id`) ON DELETE SET NULL,
  CONSTRAINT `adjunto_documento_no_contable_ibfk_3` FOREIGN KEY (`subido_por`) REFERENCES `usuario` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `adjunto_movilidad`
--

DROP TABLE IF EXISTS `adjunto_movilidad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `adjunto_movilidad` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `planilla_id` int(11) NOT NULL,
  `detalle_id` int(11) DEFAULT NULL,
  `tipo_archivo` enum('EVIDENCIA','XML') NOT NULL DEFAULT 'EVIDENCIA',
  `nombre_archivo` varchar(150) NOT NULL,
  `ruta` varchar(300) NOT NULL,
  `subido_por` int(11) NOT NULL,
  `fecha_subida` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `planilla_id` (`planilla_id`),
  KEY `subido_por` (`subido_por`),
  KEY `idx_adj_movilidad_detalle_tipo` (`detalle_id`,`tipo_archivo`),
  CONSTRAINT `adjunto_movilidad_ibfk_1` FOREIGN KEY (`planilla_id`) REFERENCES `planilla_movilidad` (`id`),
  CONSTRAINT `adjunto_movilidad_ibfk_3` FOREIGN KEY (`subido_por`) REFERENCES `usuario` (`id`),
  CONSTRAINT `fk_adjm_detalle` FOREIGN KEY (`detalle_id`) REFERENCES `planilla_movilidad_detalle` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `area`
--

DROP TABLE IF EXISTS `area`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `area` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `empresa_id` int(11) NOT NULL,
  `nombre` varchar(60) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `empresa_id` (`empresa_id`),
  CONSTRAINT `area_ibfk_1` FOREIGN KEY (`empresa_id`) REFERENCES `empresa` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `caja_chica`
--

DROP TABLE IF EXISTS `caja_chica`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `caja_chica` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `numero` int(11) NOT NULL,
  `numero_activo` int(11) GENERATED ALWAYS AS (if(`estado_general` = 'ANULADO',NULL,`numero`)) STORED,
  `fondo_id` int(11) DEFAULT NULL,
  `trabajador_id` int(11) NOT NULL,
  `empresa_id` int(11) NOT NULL,
  `periodo_inicio` date NOT NULL,
  `periodo_fin` date NOT NULL,
  `fecha_emision` date NOT NULL,
  `saldo_inicial` decimal(10,2) NOT NULL DEFAULT 0.00,
  `monto_rendicion` decimal(10,2) DEFAULT NULL,
  `total_egresos` decimal(10,2) NOT NULL DEFAULT 0.00,
  `estado_general` enum('BORRADOR','EN_REVISION','RECHAZADO','VISADO','ANULADO') NOT NULL DEFAULT 'BORRADOR',
  `nivel_actual_id` tinyint(3) unsigned DEFAULT NULL,
  `motivo_rechazo` varchar(999) DEFAULT NULL,
  `saldo_final` decimal(10,2) DEFAULT NULL,
  `liquidado` tinyint(1) NOT NULL DEFAULT 0,
  `fecha_liquidacion` datetime DEFAULT NULL,
  `txt_descargado` tinyint(1) NOT NULL DEFAULT 0,
  `txt_fecha_descarga` datetime DEFAULT NULL,
  `txt_banco` enum('BBVA','BCP') DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_cc_numero_activo` (`trabajador_id`,`empresa_id`,`numero_activo`),
  UNIQUE KEY `uq_cc_fondo_numero_activo` (`fondo_id`,`numero_activo`),
  KEY `nivel_actual_id` (`nivel_actual_id`),
  KEY `idx_caja_chica_pago` (`empresa_id`,`estado_general`,`txt_descargado`),
  CONSTRAINT `caja_chica_ibfk_1` FOREIGN KEY (`fondo_id`) REFERENCES `fondo` (`id`),
  CONSTRAINT `caja_chica_ibfk_3` FOREIGN KEY (`nivel_actual_id`) REFERENCES `nivel_aprobacion` (`id`),
  CONSTRAINT `fk_cc_empresa` FOREIGN KEY (`empresa_id`) REFERENCES `empresa` (`id`),
  CONSTRAINT `fk_cc_trabajador` FOREIGN KEY (`trabajador_id`) REFERENCES `trabajador` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `cargo`
--

DROP TABLE IF EXISTS `cargo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cargo` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `cargo_padre_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `nombre` (`nombre`),
  KEY `cargo_padre_id` (`cargo_padre_id`),
  CONSTRAINT `cargo_ibfk_1` FOREIGN KEY (`cargo_padre_id`) REFERENCES `cargo` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `comprobante`
--

DROP TABLE IF EXISTS `comprobante`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `comprobante` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `tipo_comprobante_id` int(11) NOT NULL,
  `serie` varchar(10) NOT NULL,
  `numero` varchar(20) NOT NULL,
  `fecha` date NOT NULL,
  `monto` decimal(10,2) NOT NULL,
  `proveedor_ruc` varchar(11) DEFAULT NULL,
  `proveedor_razon_social` varchar(200) DEFAULT NULL,
  `proveedor_condicion_sunat` varchar(50) DEFAULT NULL,
  `proveedor_estado_sunat` varchar(50) DEFAULT NULL,
  `proveedor_valido` tinyint(1) DEFAULT NULL,
  `fecha_verificacion_proveedor` datetime DEFAULT NULL,
  `cpe_estado_sunat` varchar(40) DEFAULT NULL,
  `cpe_estado_ruc` varchar(40) DEFAULT NULL,
  `cpe_condicion_ruc` varchar(40) DEFAULT NULL,
  `fecha_verificacion_cpe` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tipo_comprobante_id` (`tipo_comprobante_id`,`serie`,`numero`),
  CONSTRAINT `comprobante_ibfk_1` FOREIGN KEY (`tipo_comprobante_id`) REFERENCES `tipo_comprobante` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `configuracion`
--

DROP TABLE IF EXISTS `configuracion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `configuracion` (
  `clave` varchar(60) NOT NULL,
  `valor` varchar(255) NOT NULL,
  PRIMARY KEY (`clave`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `documento_contable`
--

DROP TABLE IF EXISTS `documento_contable`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `documento_contable` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `numero` int(11) NOT NULL,
  `trabajador_id` int(11) NOT NULL,
  `area_id` int(11) NOT NULL,
  `periodo_inicio` date NOT NULL,
  `periodo_fin` date NOT NULL,
  `fecha_rendicion` date NOT NULL,
  `resumen_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `trabajador_id` (`trabajador_id`,`numero`),
  KEY `area_id` (`area_id`),
  KEY `resumen_id` (`resumen_id`),
  CONSTRAINT `documento_contable_ibfk_1` FOREIGN KEY (`trabajador_id`) REFERENCES `trabajador` (`id`),
  CONSTRAINT `documento_contable_ibfk_2` FOREIGN KEY (`area_id`) REFERENCES `area` (`id`),
  CONSTRAINT `documento_contable_ibfk_3` FOREIGN KEY (`resumen_id`) REFERENCES `caja_chica` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `documento_contable_detalle`
--

DROP TABLE IF EXISTS `documento_contable_detalle`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `documento_contable_detalle` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `documento_contable_id` int(11) NOT NULL,
  `item` int(11) NOT NULL,
  `fecha` date NOT NULL,
  `concepto` varchar(200) NOT NULL,
  `monto` decimal(10,2) NOT NULL,
  `comprobante_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `documento_contable_id` (`documento_contable_id`),
  KEY `comprobante_id` (`comprobante_id`),
  CONSTRAINT `documento_contable_detalle_ibfk_1` FOREIGN KEY (`documento_contable_id`) REFERENCES `documento_contable` (`id`),
  CONSTRAINT `documento_contable_detalle_ibfk_2` FOREIGN KEY (`comprobante_id`) REFERENCES `comprobante` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `documento_no_contable`
--

DROP TABLE IF EXISTS `documento_no_contable`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `documento_no_contable` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `numero` int(11) NOT NULL,
  `trabajador_id` int(11) NOT NULL,
  `area_id` int(11) NOT NULL,
  `periodo_inicio` date NOT NULL,
  `periodo_fin` date NOT NULL,
  `fecha_rendicion` date NOT NULL,
  `resumen_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `trabajador_id` (`trabajador_id`,`numero`),
  KEY `area_id` (`area_id`),
  KEY `resumen_id` (`resumen_id`),
  CONSTRAINT `documento_no_contable_ibfk_1` FOREIGN KEY (`trabajador_id`) REFERENCES `trabajador` (`id`),
  CONSTRAINT `documento_no_contable_ibfk_2` FOREIGN KEY (`area_id`) REFERENCES `area` (`id`),
  CONSTRAINT `documento_no_contable_ibfk_3` FOREIGN KEY (`resumen_id`) REFERENCES `caja_chica` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `documento_no_contable_detalle`
--

DROP TABLE IF EXISTS `documento_no_contable_detalle`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `documento_no_contable_detalle` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `documento_no_contable_id` int(11) NOT NULL,
  `item` int(11) NOT NULL,
  `tipo_documento_id` int(11) NOT NULL,
  `descripcion` varchar(255) NOT NULL,
  `fecha_documento` date NOT NULL,
  `numero_paginas` smallint(5) unsigned DEFAULT NULL,
  `observaciones` varchar(255) DEFAULT NULL,
  `monto` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `documento_no_contable_id` (`documento_no_contable_id`),
  KEY `tipo_documento_id` (`tipo_documento_id`),
  CONSTRAINT `documento_no_contable_detalle_ibfk_1` FOREIGN KEY (`documento_no_contable_id`) REFERENCES `documento_no_contable` (`id`),
  CONSTRAINT `documento_no_contable_detalle_ibfk_2` FOREIGN KEY (`tipo_documento_id`) REFERENCES `tipo_documento_no_contable` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `empresa`
--

DROP TABLE IF EXISTS `empresa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `empresa` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `ruc` varchar(11) NOT NULL,
  `razon_social` varchar(200) NOT NULL,
  `sello_ruta` varchar(300) DEFAULT NULL,
  `cuenta_cargo_bbva` varchar(20) DEFAULT NULL,
  `cuenta_cargo_bbva_fecha_actualizacion` datetime DEFAULT NULL,
  `cuenta_cargo_bcp` varchar(13) DEFAULT NULL,
  `tipo_cuenta_cargo_bcp` enum('C','M') DEFAULT 'C',
  `cuenta_cargo_bcp_fecha_actualizacion` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `ruc` (`ruc`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `empresa_cliente`
--

DROP TABLE IF EXISTS `empresa_cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `empresa_cliente` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `ruc_cli` varchar(11) DEFAULT NULL,
  `razon_social_cli` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `ruc_cli` (`ruc_cli`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `evento_caja_chica`
--

DROP TABLE IF EXISTS `evento_caja_chica`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `evento_caja_chica` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `caja_chica_id` int(11) NOT NULL,
  `nivel_id` tinyint(3) unsigned DEFAULT NULL,
  `evento` enum('CREADO','ENVIADO','APROBADO','AUTO_VALIDADO','RECHAZADO','RECHAZO_REVISADO','ANULADO','TXT_DESCARGADO','TXT_REACTIVADO','EDITADO_CONTABILIDAD') NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `motivo` varchar(999) DEFAULT NULL,
  `fecha` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `caja_chica_id` (`caja_chica_id`),
  KEY `usuario_id` (`usuario_id`),
  KEY `nivel_id` (`nivel_id`),
  CONSTRAINT `evento_caja_chica_ibfk_1` FOREIGN KEY (`caja_chica_id`) REFERENCES `caja_chica` (`id`),
  CONSTRAINT `evento_caja_chica_ibfk_2` FOREIGN KEY (`usuario_id`) REFERENCES `usuario` (`id`),
  CONSTRAINT `evento_caja_chica_ibfk_3` FOREIGN KEY (`nivel_id`) REFERENCES `nivel_aprobacion` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `firma_digital`
--

DROP TABLE IF EXISTS `firma_digital`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `firma_digital` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `tipo` enum('PERSONAL','GERENCIA','CONTABILIDAD') NOT NULL DEFAULT 'PERSONAL',
  `usuario_id` int(11) DEFAULT NULL,
  `empresa_id` int(11) DEFAULT NULL,
  `ruta_imagen` varchar(300) NOT NULL,
  `fecha_registro` datetime NOT NULL DEFAULT current_timestamp(),
  `fecha_actualizacion` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `empresa_id` (`empresa_id`),
  KEY `idx_firma_tipo_usuario` (`tipo`,`usuario_id`),
  KEY `idx_firma_tipo_empresa` (`tipo`,`empresa_id`),
  KEY `idx_firma_usuario` (`usuario_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `fondo`
--

DROP TABLE IF EXISTS `fondo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fondo` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `empresa_id` int(11) NOT NULL,
  `trabajador_id` int(11) NOT NULL,
  `tipo` enum('RECURRENTE','NO_RECURRENTE') NOT NULL,
  `monto_asignado` decimal(10,2) NOT NULL,
  `asignado_por` int(11) NOT NULL,
  `fecha_asignacion` date NOT NULL,
  `fecha_desembolso` datetime DEFAULT NULL,
  `banco_desembolso` enum('BBVA','BCP') DEFAULT NULL,
  `estado` enum('PENDIENTE_DESEMBOLSO','ACTIVO','CERRADO','ANULADO') NOT NULL DEFAULT 'PENDIENTE_DESEMBOLSO',
  PRIMARY KEY (`id`),
  KEY `empresa_id` (`empresa_id`),
  KEY `trabajador_id` (`trabajador_id`),
  KEY `asignado_por` (`asignado_por`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `nivel_aprobacion`
--

DROP TABLE IF EXISTS `nivel_aprobacion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `nivel_aprobacion` (
  `id` tinyint(3) unsigned NOT NULL AUTO_INCREMENT,
  `codigo` varchar(30) NOT NULL,
  `nombre` varchar(60) NOT NULL,
  `orden` tinyint(3) unsigned NOT NULL,
  `rol_requerido` enum('CONTABILIDAD','CONTROL','JEFATURA','GERENCIA','TESORERIA') NOT NULL,
  `firma_visible` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`),
  UNIQUE KEY `orden` (`orden`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `planilla_movilidad`
--

DROP TABLE IF EXISTS `planilla_movilidad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `planilla_movilidad` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `numero` int(11) NOT NULL,
  `trabajador_id` int(11) NOT NULL,
  `resumen_id` int(11) DEFAULT NULL,
  `periodo_inicio` date NOT NULL,
  `periodo_fin` date NOT NULL,
  `fecha_emision` date NOT NULL,
  `total` decimal(10,2) NOT NULL DEFAULT 0.00,
  PRIMARY KEY (`id`),
  UNIQUE KEY `trabajador_id` (`trabajador_id`,`numero`),
  KEY `fk_pm_resumen` (`resumen_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `planilla_movilidad_detalle`
--

DROP TABLE IF EXISTS `planilla_movilidad_detalle`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `planilla_movilidad_detalle` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `planilla_id` int(11) NOT NULL,
  `item` int(11) NOT NULL,
  `fecha` date NOT NULL,
  `motivo` varchar(200) NOT NULL,
  `origen` varchar(100) NOT NULL,
  `destino` varchar(100) NOT NULL,
  `monto` decimal(10,2) NOT NULL,
  `tipo_evidencia` enum('YAPE','PLIN','TRANSFERENCIA','NINGUNO') NOT NULL DEFAULT 'NINGUNO',
  `observacion_evidencia` varchar(255) DEFAULT NULL,
  `validado` tinyint(1) NOT NULL DEFAULT 0,
  `validado_por` int(11) DEFAULT NULL,
  `fecha_validacion` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `planilla_id` (`planilla_id`),
  KEY `validado_por` (`validado_por`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tipo_comprobante`
--

DROP TABLE IF EXISTS `tipo_comprobante`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tipo_comprobante` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(40) NOT NULL,
  `codigo_sunat` varchar(4) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tipo_documento_no_contable`
--

DROP TABLE IF EXISTS `tipo_documento_no_contable`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tipo_documento_no_contable` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(60) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trabajador`
--

DROP TABLE IF EXISTS `trabajador`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `trabajador` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `empresa_id` int(11) NOT NULL,
  `area_id` int(11) NOT NULL,
  `cargo_id` int(11) DEFAULT NULL,
  `codigo_ts` varchar(16) DEFAULT NULL,
  `dni` varchar(15) NOT NULL,
  `nombres` varchar(150) NOT NULL,
  `empresa_cliente_id` int(11) DEFAULT NULL,
  `jefe_usuario_id` int(11) DEFAULT NULL,
  `cuenta_bbva` varchar(20) DEFAULT NULL,
  `cuenta_bbva_fecha_sincronizacion` datetime DEFAULT NULL,
  `cuenta_bcp` varchar(14) DEFAULT NULL,
  `tipo_cuenta_bcp` enum('A','C','M') DEFAULT NULL,
  `cuenta_bcp_fecha_actualizacion` datetime DEFAULT NULL,
  `banco_predeterminado` enum('BBVA','BCP') DEFAULT NULL,
  `cuenta_bbva_verificada` tinyint(1) NOT NULL DEFAULT 1,
  `cuenta_bcp_verificada` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`),
  KEY `empresa_id` (`empresa_id`),
  KEY `area_id` (`area_id`),
  KEY `cargo_id` (`cargo_id`),
  KEY `fk_empresa_cliente_id` (`empresa_cliente_id`),
  KEY `idx_codigo_ts` (`codigo_ts`),
  KEY `idx_trabajador_jefe` (`jefe_usuario_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `usuario`
--

DROP TABLE IF EXISTS `usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `trabajador_id` int(11) DEFAULT NULL,
  `username` varchar(50) NOT NULL,
  `correo` varchar(254) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `rol` enum('SOLICITANTE','TESORERIA','CONTABILIDAD','CONTROL','JEFATURA','GERENCIA','ADMIN') NOT NULL,
  `estado` enum('ACTIVO','INACTIVO') NOT NULL DEFAULT 'ACTIVO',
  `creado_por` int(11) DEFAULT NULL,
  `fecha_creacion` datetime NOT NULL DEFAULT current_timestamp(),
  `es_admin` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `uq_usuario_correo` (`correo`),
  KEY `trabajador_id` (`trabajador_id`),
  KEY `creado_por` (`creado_por`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-30  9:08:09
