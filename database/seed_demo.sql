-- T-RINDE — Datos semilla 100% ficticios para demostración local en Docker
-- Contraseña de todos los usuarios demo: demo1234

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- 1. Empresas demo (RUCs y cuentas bancarias ficticias)
INSERT INTO `empresa` (`id`, `ruc`, `razon_social`, `cuenta_cargo_bbva`, `cuenta_cargo_bcp`, `tipo_cuenta_cargo_bcp`) VALUES
(1, '20100000001', 'EMPRESA DEMO NORTE S.A.C.', '00110123010000000123', '1931000000011', 'C'),
(2, '20100000002', 'EMPRESA DEMO SUR S.A.C.',   '00110456010000000456', '1932000000022', 'C');

-- 2. Áreas
INSERT INTO `area` (`id`, `empresa_id`, `nombre`) VALUES
(1, 1, 'Operaciones'),
(2, 1, 'Administración y Finanzas'),
(3, 1, 'Gerencia General');

-- 3. Cargos
INSERT INTO `cargo` (`id`, `nombre`, `cargo_padre_id`) VALUES
(1, 'Gerente General', NULL),
(2, 'Jefe de Operaciones', 1),
(3, 'Analista de Operaciones', 2),
(4, 'Contador General', 1),
(5, 'Analista de Control Interno', 1),
(6, 'Responsable de Tesorería', 1);

-- 4. Catálogos SUNAT y documentos no contables
INSERT INTO `tipo_comprobante` (`id`, `nombre`, `codigo_sunat`) VALUES
(1, 'Factura', '01'),
(2, 'Boleta de Venta', '03'),
(3, 'Recibo por Honorarios', '02'),
(4, 'Ticket', '12');

INSERT INTO `tipo_documento_no_contable` (`id`, `nombre`) VALUES
(1, 'Recibo interno'),
(2, 'Vale de caja'),
(3, 'Peaje / Estacionamiento');

INSERT INTO `configuracion` (`clave`, `valor`) VALUES
('dia_cierre_mensual', '25');

-- 5. Niveles de aprobación (5 etapas)
INSERT INTO `nivel_aprobacion` (`id`, `codigo`, `nombre`, `orden`, `rol_requerido`, `firma_visible`) VALUES
(1, 'JEFATURA',     'Jefatura',     1, 'JEFATURA',     1),
(2, 'CONTABILIDAD', 'Contabilidad', 2, 'CONTABILIDAD', 1),
(3, 'CONTROL',      'Control',      3, 'CONTROL',      1),
(4, 'GERENCIA',     'Gerencia',     4, 'GERENCIA',     1),
(5, 'TESORERIA',    'Tesorería',    5, 'TESORERIA',    1);

-- 6. Trabajadores ficticios (DNIs y cuentas 100% de ejemplo)
INSERT INTO `trabajador` (
  `id`, `empresa_id`, `area_id`, `cargo_id`, `dni`, `nombres`,
  `jefe_usuario_id`, `cuenta_bbva`, `cuenta_bcp`, `tipo_cuenta_bcp`,
  `banco_predeterminado`, `cuenta_bbva_verificada`, `cuenta_bcp_verificada`
) VALUES
(1, 1, 1, 3, '70000001', 'CARLOS MENDOZA RUIZ',     2, '00110123020001112233', '19390001112233', 'A', 'BBVA', 1, 1),
(2, 1, 1, 2, '70000002', 'LAURA PAREDES SILVA',     5, '00110123020002223344', '19390002223344', 'A', 'BCP',  1, 1),
(3, 1, 2, 4, '70000003', 'JORGE CASTILLO VERA',     5, '00110123020003334455', NULL,             NULL, 'BBVA', 1, 1),
(4, 1, 2, 5, '70000004', 'ELENA RAMOS TORRES',      5, '00110123020004445566', NULL,             NULL, 'BBVA', 1, 1),
(5, 1, 3, 1, '70000005', 'RICARDO SALAZAR LEÓN', NULL, '00110123020005556677', NULL,             NULL, 'BBVA', 1, 1),
(6, 1, 2, 6, '70000006', 'MARÍA FERNÁNDEZ DÍAZ',    5, '00110123020006667788', '19390006667788', 'A', 'BCP',  1, 1);

-- 7. Usuarios demo (contraseña local de demo: demo1234)
INSERT INTO `usuario` (`id`, `trabajador_id`, `username`, `correo`, `password`, `rol`, `estado`, `es_admin`) VALUES
(1, 1, 'solicitante',  'solicitante@demo.local',  'demo1234', 'SOLICITANTE',  'ACTIVO', 0),
(2, 2, 'jefatura',     'jefatura@demo.local',     'demo1234', 'JEFATURA',     'ACTIVO', 0),
(3, 3, 'contabilidad', 'contabilidad@demo.local', 'demo1234', 'CONTABILIDAD', 'ACTIVO', 0),
(4, 4, 'control',      'control@demo.local',      'demo1234', 'CONTROL',      'ACTIVO', 0),
(5, 5, 'gerencia',     'gerencia@demo.local',     'demo1234', 'GERENCIA',     'ACTIVO', 0),
(6, 6, 'tesoreria',    'tesoreria@demo.local',    'demo1234', 'TESORERIA',    'ACTIVO', 1);

-- 8. Fondos de caja chica demo
INSERT INTO `fondo` (
  `id`, `empresa_id`, `trabajador_id`, `tipo`, `monto_asignado`,
  `asignado_por`, `fecha_asignacion`, `fecha_desembolso`, `banco_desembolso`, `estado`
) VALUES
(1, 1, 1, 'RECURRENTE',    1500.00, 6, '2026-11-01', '2026-11-02 10:00:00', 'BBVA', 'ACTIVO'),
(2, 1, 2, 'NO_RECURRENTE',  450.00, 6, '2026-11-15', NULL,                  NULL,   'PENDIENTE_DESEMBOLSO');

-- 9. Resúmenes de caja chica demo (1 en revisión en Jefatura + 1 visado listo para pago TXT BBVA)
INSERT INTO `caja_chica` (
  `id`, `numero`, `fondo_id`, `trabajador_id`, `empresa_id`,
  `periodo_inicio`, `periodo_fin`, `fecha_emision`,
  `saldo_inicial`, `monto_rendicion`, `total_egresos`,
  `estado_general`, `nivel_actual_id`, `saldo_final`, `liquidado`, `txt_descargado`
) VALUES
(1, 1, 1, 1, 1, '2026-11-01', '2026-11-15', '2026-11-16', 1500.00, 385.50, 385.50, 'VISADO',      NULL, 1114.50, 1, 0),
(2, 2, 1, 1, 1, '2026-11-16', '2026-11-30', '2026-11-30', 1500.00, 210.00, 210.00, 'EN_REVISION',    1, 1290.00, 0, 0);

-- 10. Comprobantes y documentos contables de ejemplo
INSERT INTO `comprobante` (
  `id`, `tipo_comprobante_id`, `serie`, `numero`, `fecha`, `monto`,
  `proveedor_ruc`, `proveedor_razon_social`, `proveedor_condicion_sunat`,
  `proveedor_estado_sunat`, `proveedor_valido`, `cpe_estado_sunat`
) VALUES
(1, 1, 'F001', '00001234', '2026-11-05', 245.50, '20100000099', 'FERRETERÍA INDUSTRIAL DEMO S.A.C.', 'HABIDO', 'ACTIVO', 1, 'ACEPTADO'),
(2, 2, 'B001', '00004567', '2026-11-10', 140.00, '20100000088', 'LIBRERÍA COMERCIAL DEMO E.I.R.L.',  'HABIDO', 'ACTIVO', 1, 'ACEPTADO'),
(3, 1, 'F002', '00000890', '2026-11-20', 210.00, '20100000077', 'SUMINISTROS DE OFICINA DEMO S.A.C.','HABIDO', 'ACTIVO', 1, 'ACEPTADO');

INSERT INTO `documento_contable` (`id`, `numero`, `trabajador_id`, `area_id`, `periodo_inicio`, `periodo_fin`, `fecha_rendicion`, `resumen_id`) VALUES
(1, 1, 1, 1, '2026-11-01', '2026-11-15', '2026-11-16', 1),
(2, 2, 1, 1, '2026-11-16', '2026-11-30', '2026-11-30', 2);

INSERT INTO `documento_contable_detalle` (`id`, `documento_contable_id`, `item`, `fecha`, `concepto`, `monto`, `comprobante_id`) VALUES
(1, 1, 1, '2026-11-05', 'Compra de insumos de mantenimiento preventivo', 245.50, 1),
(2, 1, 2, '2026-11-10', 'Útiles de oficina y papelería para operaciones', 140.00, 2),
(3, 2, 1, '2026-11-20', 'Reposición de suministros de impresión',         210.00, 3);

-- 11. Eventos de auditoría demo
INSERT INTO `evento_caja_chica` (`caja_chica_id`, `nivel_id`, `evento`, `usuario_id`, `motivo`, `fecha`) VALUES
(1, NULL, 'CREADO',   1, NULL, '2026-11-16 09:00:00'),
(1, 1,    'ENVIADO',  1, NULL, '2026-11-16 09:15:00'),
(1, 1,    'APROBADO', 2, NULL, '2026-11-16 10:00:00'),
(1, 2,    'APROBADO', 3, NULL, '2026-11-16 11:00:00'),
(1, 3,    'APROBADO', 4, NULL, '2026-11-16 12:00:00'),
(1, 4,    'APROBADO', 5, NULL, '2026-11-16 14:30:00'),
(1, 5,    'APROBADO', 6, NULL, '2026-11-16 16:00:00'),
(2, NULL, 'CREADO',   1, NULL, '2026-11-30 09:00:00'),
(2, 1,    'ENVIADO',  1, NULL, '2026-11-30 09:20:00');

SET FOREIGN_KEY_CHECKS = 1;
