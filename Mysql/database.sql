CREATE DATABASE IF NOT EXISTS armony_stetic;
USE armony_stetic;

CREATE TABLE IF NOT EXISTS Clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    telefono VARCHAR(15) NOT NULL,
    contrasena VARCHAR(255) NOT NULL,
    direccion VARCHAR(255) NOT NULL,
    estado ENUM('activo', 'inactivo') DEFAULT 'activo'
);

CREATE TABLE Tratamientos (
    id_tratamiento INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    duracion INT NOT NULL COMMENT 'Duración en minutos',
    precio DECIMAL(10,2) NOT NULL,
    estado ENUM('activo', 'inactivo') DEFAULT 'activo'
);

CREATE TABLE Citas (
    id_cita INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_tratamiento INT NOT NULL,
    fecha DATE NOT NULL,
    hora TIME NOT NULL,
    estado ENUM('pendiente', 'confirmada', 'cancelada') DEFAULT 'pendiente',
    FOREIGN KEY (id_cliente) REFERENCES Clientes(id_cliente) ON DELETE CASCADE,
    FOREIGN KEY (id_tratamiento) REFERENCES Tratamientos(id_tratamiento) ON DELETE CASCADE
);

CREATE TABLE Administradores (
    id_admin INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    telefono VARCHAR(15) NOT NULL,
    estado ENUM('activo', 'inactivo') DEFAULT 'activo',
    contrasena VARCHAR(255) NOT NULL
);

CREATE TABLE IF NOT EXISTS Reportes (
    id_reporte INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(100) NOT NULL,
    descripcion TEXT NOT NULL,
    tipo ENUM('cliente', 'cita', 'sistema') NOT NULL,
    fecha_reporte TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    id_admin INT NOT NULL,
    FOREIGN KEY (id_admin) REFERENCES Administradores(id_admin) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS Notificaciones (
    id_notificacion INT AUTO_INCREMENT PRIMARY KEY,
    mensaje VARCHAR(255) NOT NULL,
    fecha DATETIME DEFAULT CURRENT_TIMESTAMP,
    leida BOOLEAN DEFAULT FALSE,
    id_admin INT DEFAULT NULL,
    id_cliente INT DEFAULT NULL,
    tipo ENUM('sistema', 'cita', 'cliente') DEFAULT 'sistema',
    FOREIGN KEY (id_admin) REFERENCES Administradores(id_admin) ON DELETE SET NULL,
    FOREIGN KEY (id_cliente) REFERENCES Clientes(id_cliente) ON DELETE SET NULL
);

CREATE TABLE IF NOT EXISTS pagos (
    id_pago INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_tratamiento INT NOT NULL,
    id_admin INT DEFAULT NULL,
    fecha_pago DATE NOT NULL,
    total DECIMAL(10,2) NOT NULL,
    metodo_pago ENUM('efectivo', 'tarjeta', 'transferencia') NOT NULL,
    estado_pago ENUM('completado', 'pendiente', 'fallido', 'reembolsado') DEFAULT 'completado',
    numero_referencia VARCHAR(50) DEFAULT NULL,
    observaciones TEXT DEFAULT NULL,
    FOREIGN KEY (id_cliente) REFERENCES Clientes(id_cliente) ON DELETE CASCADE,
    FOREIGN KEY (id_tratamiento) REFERENCES Tratamientos(id_tratamiento) ON DELETE CASCADE,
    FOREIGN KEY (id_admin) REFERENCES Administradores(id_admin) ON DELETE SET NULL
);

-- Insertar datos en Tratamientos (con estado)
INSERT INTO Tratamientos (nombre, descripcion, duracion, precio, estado) VALUES
('Masaje corporal', 'Masaje terapéutico para relajar todo el cuerpo.', 60, 240000.00, 'activo'),
('Limpieza facial profunda', 'Tratamiento de limpieza de la piel del rostro.', 45, 180000.00, 'activo'),
('Tratamiento capilar', 'Tratamiento para mejorar la salud del cuero cabelludo y el cabello.', 30, 200000.00, 'activo'),
('Manicura', 'Cuidado y embellecimiento de las uñas de las manos.', 45, 140000.00, 'activo'),
('Pedicura', 'Cuidado y embellecimiento de las uñas de los pies.', 50, 160000.00, 'activo');

-- Insertar datos en Clientes
INSERT INTO Clientes (nombre, email, telefono, contrasena, direccion, estado) VALUES
('Laura Fernández', 'laura.fernandez2023@example.com', '3607890123', SHA2('54321', 256), 'Calle Ficticia 123, Ciudad, País', 'activo'),
('Marcos Pérez', 'marcos.perez2023@example.com', '3708901234', SHA2('65432', 256), 'Avenida Real 456, Ciudad, País', 'activo'),
('Isabel García', 'isabel.garcia2023@example.com', '3809012345', SHA2('245644', 256), 'Calle Los Olivos 789, Ciudad, País', 'activo'),
('Ricardo López', 'ricardo.lopez2023@example.com', '3900123456', SHA2('879086', 256), 'Avenida Central 101, Ciudad, País', 'activo'),
('Verónica Sánchez', 'veronica.sanchez2023@example.com', '4001234567', SHA2('rtyui', 256), 'Calle del Sol 202, Ciudad, País', 'activo'),
('Ana Martínez', 'ana.martinez@example.com', '4112345678', SHA2('passwordAna', 256), 'Calle La Paz 303, Ciudad, País', 'activo'),
('Carlos Ruiz', 'carlos.ruiz@example.com', '4223456789', SHA2('12345Carlos', 256), 'Calle de la Luna 404, Ciudad, País', 'activo'),
('Lucía Torres', 'lucia.torres@example.com', '4334567890', SHA2('lucia789', 256), 'Avenida de la Libertad 505, Ciudad, País', 'activo'),
('David Gómez', 'david.gomez@example.com', '4445678901', SHA2('david1234', 256), 'Calle del Mar 606, Ciudad, País', 'activo'),
('Sofía Hernández', 'sofia.hernandez@example.com', '4556789012', SHA2('sofia2023', 256), 'Calle del Parque 707, Ciudad, País', 'activo');

-- Insertar datos en Citas
INSERT INTO Citas (id_cliente, id_tratamiento, fecha, hora, estado) VALUES
(1, 1, '2023-10-21', '09:30:00', 'confirmada'),
(2, 2, '2023-10-22', '10:30:00', 'pendiente'),
(3, 3, '2023-10-23', '11:30:00', 'cancelada'),
(4, 4, '2023-10-24', '12:30:00', 'pendiente'),
(5, 5, '2023-10-25', '13:30:00', 'confirmada'),
(6, 1, '2023-11-10', '14:30:00', 'confirmada'),
(7, 2, '2023-11-12', '15:00:00', 'pendiente'),
(8, 3, '2023-11-15', '16:00:00', 'cancelada'),
(9, 4, '2023-11-18', '17:00:00', 'pendiente'),
(10, 5, '2023-11-20', '18:00:00', 'confirmada');

-- Insertar datos en Administradores
INSERT INTO Administradores (nombre, email, telefono, estado, contrasena) VALUES
('Adriana Torres', 'adriana.torres@armonystetic.com', '3001112233', 'activo', SHA2('adminAdriana123', 256)),
('Luis Gómez', 'luis.gomez@armonystetic.com', '3002223344', 'activo', SHA2('adminLuis456', 256)),
('Gabriela Ruiz', 'gabriela.ruiz@armonystetic.com', '3003334455', 'activo', SHA2('adminGabriela789', 256)),
('Fernando Martínez', 'fernando.martinez@armonystetic.com', '3004445566', 'activo', SHA2('adminFernando101', 256)),
('Patricia Fernández', 'patricia.fernandez@armonystetic.com', '3005556677', 'activo', SHA2('adminPatricia112', 256));

-- Insertar datos en Reportes
INSERT INTO Reportes (titulo, descripcion, tipo, id_admin) VALUES
('Cliente no asistió', 'El cliente Laura Fernández no asistió a su cita del 21 de octubre.', 'cliente', 1),
('Cancelación frecuente', 'Ricardo López ha cancelado 3 citas en el último mes.', 'cliente', 2),
('Error en sistema de reservas', 'El sistema duplicó una cita para el mismo horario.', 'sistema', 3),
('Solicitud de reprogramación', 'Cliente solicitó cambio de cita por enfermedad.', 'cita', 4),
('Fallo en notificación', 'El cliente no recibió la notificación de su cita.', 'sistema', 5),
('Incidente en sala de espera', 'Cliente reportó incomodidad con el tiempo de espera.', 'cliente', 1),
('Cita no registrada', 'Una cita realizada no aparece en el historial del cliente.', 'sistema', 2),
('Cliente cambió tratamiento', 'El cliente solicitó cambiar de tratamiento al llegar.', 'cita', 3),
('Sugerencia del cliente', 'Cliente propone nuevos horarios más flexibles.', 'cliente', 4),
('Sistema lento', 'Administradores reportaron lentitud en la interfaz de citas.', 'sistema', 5);

-- Ejemplo de notificaciones
INSERT INTO Notificaciones (mensaje, tipo, id_admin, leida) VALUES
('Nueva cita programada para mañana', 'cita', 1, FALSE),
('Recordatorio: Reunión de personal', 'sistema', 2, FALSE),
('Cliente Laura Fernández canceló su cita', 'cliente', 1, FALSE),
('Sistema: Actualización completada', 'sistema', NULL, TRUE);

-- Insertar datos de ejemplo en pagos
INSERT INTO pagos (id_cliente, id_tratamiento, id_admin, fecha_pago, total, metodo_pago, estado_pago, numero_referencia, observaciones) VALUES
(1, 1, 1, '2024-01-15', 240000.00, 'tarjeta', 'completado', 'REF001', 'Pago por masaje corporal'),
(2, 2, 2, '2024-01-20', 180000.00, 'efectivo', 'completado', 'REF002', 'Pago por limpieza facial'),
(3, 3, 1, '2024-02-10', 200000.00, 'transferencia', 'completado', 'REF003', 'Pago por tratamiento capilar'),
(3, 4, 3, '2024-02-15', 140000.00, 'tarjeta', 'completado', 'REF004', 'Pago por manicura'),
(1, 5, 2, '2024-03-01', 160000.00, 'efectivo', 'completado', 'REF005', 'Pago por pedicura'),
(2, 1, 1, '2024-03-05', 240000.00, 'tarjeta', 'pendiente', 'REF006', 'Pago pendiente por masaje corporal'),
(3, 2, 3, '2024-03-10', 180000.00, 'transferencia', 'fallido', 'REF007', 'Pago fallido por limpieza facial'),
(1, 3, 2, '2024-03-15', 200000.00, 'tarjeta', 'reembolsado', 'REF008', 'Pago reembolsado por tratamiento capilar');

SHOW TABLES LIKE 'Notificaciones';


