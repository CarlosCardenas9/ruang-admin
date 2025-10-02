USE armony_stetic;

-- Limpiar datos existentes de pagos
DELETE FROM pagos;

-- Insertar datos de ejemplo en pagos con valores correctos
INSERT INTO pagos (id_cliente, id_tratamiento, id_admin, fecha_pago, total, metodo_pago, estado_pago, numero_referencia, observaciones) VALUES
(1, 1, 1, '2024-01-15', 240000.00, 'tarjeta', 'completado', 'REF001', 'Pago por masaje corporal'),
(2, 2, 2, '2024-01-20', 180000.00, 'efectivo', 'completado', 'REF002', 'Pago por limpieza facial'),
(3, 3, 1, '2024-02-10', 200000.00, 'transferencia', 'completado', 'REF003', 'Pago por tratamiento capilar'),
(3, 4, 3, '2024-02-15', 140000.00, 'tarjeta', 'completado', 'REF004', 'Pago por manicura'),
(1, 5, 2, '2024-03-01', 160000.00, 'efectivo', 'completado', 'REF005', 'Pago por pedicura'),
(2, 1, 1, '2024-03-05', 240000.00, 'tarjeta', 'pendiente', 'REF006', 'Pago pendiente por masaje corporal'),
(3, 2, 3, '2024-03-10', 180000.00, 'transferencia', 'fallido', 'REF007', 'Pago fallido por limpieza facial'),
(1, 3, 2, '2024-03-15', 200000.00, 'tarjeta', 'reembolsado', 'REF008', 'Pago reembolsado por tratamiento capilar');