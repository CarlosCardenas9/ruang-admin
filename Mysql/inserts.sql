-- Insertar datos en Tratamientos
INSERT INTO Tratamientos (nombre, descripcion, duracion, precio, estado) VALUES
('Masaje corporal', 'Masaje terapéutico para relajar todo el cuerpo.', 60, 240000.00, 'activo'),
('Limpieza facial profunda', 'Tratamiento de limpieza de la piel del rostro.', 45, 180000.00, 'activo'),
('Tratamiento capilar', 'Tratamiento para mejorar la salud del cuero cabelludo y el cabello.', 30, 200000.00, 'activo'),
('Manicura', 'Cuidado y embellecimiento de las uñas de las manos.', 45, 140000.00, 'activo'),
('Pedicura', 'Cuidado y embellecimiento de las uñas de los pies.', 50, 160000.00, 'activo'),
('Depilación láser', 'Tratamiento de depilación permanente con láser.', 30, 320000.00, 'activo'),
('Microdermoabrasión', 'Exfoliación profunda de la piel.', 45, 260000.00, 'activo'),
('Tratamiento antiarrugas', 'Tratamiento para reducir líneas de expresión.', 60, 360000.00, 'activo'),
('Masaje facial', 'Masaje para tonificar y rejuvenecer el rostro.', 30, 160000.00, 'activo'),
('Tratamiento corporal', 'Tratamiento para modelar y tonificar el cuerpo.', 90, 480000.00, 'activo'),
('Limpieza Facial Profunda', 'Limpieza profunda de poros y exfoliación', 60, 320000.00, 'activo'),
('Masaje Relajante', 'Masaje corporal completo para relajación', 90, 480000.00, 'activo'),
('Tratamiento Anti-Aging', 'Tratamiento facial para reducción de arrugas', 75, 600000.00, 'activo'),
('Depilación Láser', 'Sesión de depilación láser en zona específica', 45, 400000.00, 'activo'),
('Manicure y Pedicure', 'Cuidado completo de uñas de manos y pies', 60, 240000.00, 'activo'),
('Peinado Profesional', 'Peinado y estilizado de cabello', 45, 200000.00, 'activo'),
('Maquillaje Profesional', 'Maquillaje completo para ocasiones especiales', 60, 280000.00, 'activo'),
('Tratamiento Capilar', 'Tratamiento intensivo para el cabello', 90, 360000.00, 'activo'),
('Masaje Descontracturante', 'Masaje para aliviar tensiones musculares', 60, 400000.00, 'activo'),
('Facial Hidratante', 'Tratamiento facial para hidratación profunda', 45, 320000.00, 'activo');

-- Insertar datos en Clientes
INSERT INTO Clientes (nombre, email, telefono, contrasena, direccion, estado) VALUES
('Laura Fernández', 'laura.fernandez@example.com', '3607890123', SHA2('54321', 256), 'Calle Ficticia 123, Ciudad, País', 'activo'),
('Marcos Pérez', 'marcos.perez@example.com', '3708901234', SHA2('65432', 256), 'Avenida Real 456, Ciudad, País', 'activo'),
('Isabel García', 'isabel.garcia@example.com', '3809012345', SHA2('245644', 256), 'Calle Los Olivos 789, Ciudad, País', 'activo'),
('Ricardo López', 'ricardo.lopez@example.com', '3900123456', SHA2('879086', 256), 'Avenida Central 101, Ciudad, País', 'activo'),
('Verónica Sánchez', 'veronica.sanchez@example.com', '4001234567', SHA2('rtyui', 256), 'Calle del Sol 202, Ciudad, País', 'activo'),
('Ana Martínez', 'ana.martinez@example.com', '4112345678', SHA2('passwordAna', 256), 'Calle La Paz 303, Ciudad, País', 'activo'),
('Carlos Ruiz', 'carlos.ruiz@example.com', '4223456789', SHA2('12345Carlos', 256), 'Calle de la Luna 404, Ciudad, País', 'activo'),
('Lucía Torres', 'lucia.torres@example.com', '4334567890', SHA2('lucia789', 256), 'Avenida de la Libertad 505, Ciudad, País', 'activo'),
('David Gómez', 'david.gomez@example.com', '4445678901', SHA2('david1234', 256), 'Calle del Mar 606, Ciudad, País', 'activo'),
('Sofía Hernández', 'sofia.hernandez@example.com', '4556789012', SHA2('sofia2023', 256), 'Calle del Parque 707, Ciudad, País', 'activo'),
('Juan Pérez', 'juan.perez@email.com', '555-0101', SHA2('cliente123', 256), 'Calle Principal 123', 'activo'),
('María García', 'maria.garcia@email.com', '555-0102', SHA2('cliente123', 256), 'Avenida Central 456', 'activo'),
('Carlos López', 'carlos.lopez@email.com', '555-0103', SHA2('cliente123', 256), 'Plaza Mayor 789', 'activo'),
('Ana Martínez', 'ana.martinez@email.com', '555-0104', SHA2('cliente123', 256), 'Calle Secundaria 321', 'activo'),
('Roberto Sánchez', 'roberto.sanchez@email.com', '555-0105', SHA2('cliente123', 256), 'Avenida Norte 654', 'activo'),
('Laura Torres', 'laura.torres@email.com', '555-0106', SHA2('cliente123', 256), 'Calle Sur 987', 'activo'),
('Miguel Rodríguez', 'miguel.rodriguez@email.com', '555-0107', SHA2('cliente123', 256), 'Plaza Central 147', 'activo'),
('Sofía Díaz', 'sofia.diaz@email.com', '555-0108', SHA2('cliente123', 256), 'Avenida Este 258', 'activo'),
('Jorge Ruiz', 'jorge.ruiz@email.com', '555-0109', SHA2('cliente123', 256), 'Calle Oeste 369', 'activo'),
('Patricia Flores', 'patricia.flores@email.com', '555-0110', SHA2('cliente123', 256), 'Plaza Norte 741', 'activo');

-- Insertar datos en Citas
INSERT INTO Citas (id_cliente, id_tratamiento, fecha, hora, estado) VALUES
(1, 1, '2024-03-21', '09:30:00', 'confirmada'),
(2, 2, '2024-03-22', '10:30:00', 'pendiente'),
(3, 3, '2024-03-23', '11:30:00', 'cancelada'),
(4, 4, '2024-03-24', '12:30:00', 'pendiente'),
(5, 5, '2024-03-25', '13:30:00', 'confirmada'),
(6, 1, '2024-03-26', '14:30:00', 'confirmada'),
(7, 2, '2024-03-27', '15:00:00', 'pendiente'),
(8, 3, '2024-03-28', '16:00:00', 'cancelada'),
(9, 4, '2024-03-29', '17:00:00', 'pendiente'),
(10, 5, '2024-03-30', '18:00:00', 'confirmada'),
(11, 6, '2024-03-31', '09:00:00', 'confirmada'),
(12, 7, '2024-04-01', '10:00:00', 'pendiente'),
(13, 8, '2024-04-02', '11:00:00', 'confirmada'),
(14, 9, '2024-04-03', '12:00:00', 'pendiente'),
(15, 10, '2024-04-04', '13:00:00', 'confirmada'),
(16, 11, '2024-04-05', '14:00:00', 'pendiente'),
(17, 12, '2024-04-06', '15:00:00', 'confirmada'),
(18, 13, '2024-04-07', '16:00:00', 'pendiente'),
(19, 14, '2024-04-08', '17:00:00', 'confirmada'),
(20, 15, '2024-04-09', '18:00:00', 'pendiente'),
(1, 16, '2024-04-10', '09:00:00', 'confirmada'),
(2, 17, '2024-04-11', '10:00:00', 'pendiente'),
(3, 18, '2024-04-12', '11:00:00', 'confirmada'),
(4, 19, '2024-04-13', '12:00:00', 'pendiente'),
(5, 20, '2024-04-14', '13:00:00', 'confirmada');

-- Insertar datos en Administradores
INSERT INTO Administradores (nombre, email, telefono, estado, contrasena) VALUES
('Adriana Torres', 'adriana.torres@armonystetic.com', '3001112233', 'activo', SHA2('adminAdriana123', 256)),
('Luis Gómez', 'luis.gomez@armonystetic.com', '3002223344', 'activo', SHA2('adminLuis456', 256)),
('Gabriela Ruiz', 'gabriela.ruiz@armonystetic.com', '3003334455', 'activo', SHA2('adminGabriela789', 256)),
('Fernando Martínez', 'fernando.martinez@armonystetic.com', '3004445566', 'activo', SHA2('adminFernando101', 256)),
('Patricia Fernández', 'patricia.fernandez@armonystetic.com', '3005556677', 'activo', SHA2('adminPatricia112', 256));

-- Insertar datos en Servicios
INSERT INTO Servicios (nombre, descripcion, precio, duracion, id_tratamiento) VALUES
('Masaje Corporal Relajante', 'Masaje terapéutico para relajar el cuerpo y aliviar el estrés.', 50.00, 60, 1),
('Limpieza Facial Profunda', 'Tratamiento para limpiar y revitalizar la piel del rostro.', 40.00, 45, 2),
('Cavitación', 'Tratamiento de reducción de grasa localizada mediante ultrasonido.', 120.00, 90, 3),
('Microblading de Cejas', 'Diseño semipermanente de cejas utilizando la técnica de microblading.', 100.00, 90, 4),
('Radiofrecuencia Facial', 'Tratamiento rejuvenecedor que mejora la elasticidad de la piel.', 80.00, 60, 5),
('Drenaje Linfático', 'Masaje para mejorar la circulación y eliminar toxinas.', 70.00, 45, 1),
('Peeling Químico', 'Tratamiento para renovar la piel y reducir imperfecciones.', 90.00, 60, 2),
('Mesoterapia', 'Tratamiento de rejuvenecimiento facial con microinyecciones.', 150.00, 90, 3),
('Uñas Acrílicas', 'Aplicación de uñas postizas con técnica acrílica.', 60.00, 90, 4),
('Masaje con Piedras Calientes', 'Masaje terapéutico utilizando piedras volcánicas calientes.', 85.00, 60, 5);

-- Insertar datos en Reportes
INSERT INTO Reportes (titulo, descripcion, tipo, id_admin) VALUES
('Reporte Mensual de Ventas', 'Análisis de ventas del mes de marzo 2024', 'sistema', 1),
('Satisfacción de Clientes', 'Encuesta de satisfacción de clientes del primer trimestre', 'cliente', 2),
('Eficiencia de Tratamientos', 'Análisis de efectividad de tratamientos faciales', 'sistema', 3),
('Horarios de Citas', 'Optimización de horarios de atención', 'cita', 4),
('Inventario de Productos', 'Control de stock de productos de belleza', 'sistema', 5),
('Tendencias de Tratamientos', 'Análisis de tratamientos más solicitados', 'sistema', 1),
('Retención de Clientes', 'Estrategias para mejorar la fidelización', 'cliente', 2),
('Capacitación de Personal', 'Plan de capacitación para el personal', 'sistema', 3),
('Mantenimiento de Equipos', 'Programa de mantenimiento preventivo', 'sistema', 4),
('Marketing Digital', 'Estrategia de redes sociales', 'sistema', 5);