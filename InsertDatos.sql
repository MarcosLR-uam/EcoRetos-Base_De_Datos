INSERT INTO Usuarios (CIF, NombreCompleto, CorreoInstitucional, ContrasenaHash, Rol, Activo, PuntosTotales)
VALUES
('ADM001', 'Laura Martínez', 'laura.martinez@uam.edu', 'admin123', 'ADMINISTRADOR', 1, 0),
('ADM002', 'Carlos Gómez', 'carlos.gomez@uam.edu', 'admin123', 'ADMINISTRADOR', 1, 0),

('EST001', 'Ana López', 'ana.lopez@uam.edu', 'est123', 'ESTUDIANTE', 1, 20),
('EST002', 'Juan Pérez', 'juan.perez@uam.edu', 'est123', 'ESTUDIANTE', 1, 10),
('EST003', 'María Sánchez', 'maria.sanchez@uam.edu', 'est123', 'ESTUDIANTE', 1, 15),
('EST004', 'Pedro Ramírez', 'pedro.ramirez@uam.edu', 'est123', 'ESTUDIANTE', 1, 5),
('EST005', 'Lucía Herrera', 'lucia.herrera@uam.edu', 'est123', 'ESTUDIANTE', 1, 12),
('EST006', 'David Torres', 'david.torres@uam.edu', 'est123', 'ESTUDIANTE', 1, 8),
('EST007', 'Sofía Cruz', 'sofia.cruz@uam.edu', 'est123', 'ESTUDIANTE', 1, 18),
('EST008', 'Miguel Castro', 'miguel.castro@uam.edu', 'est123', 'ESTUDIANTE', 1, 7),
('EST009', 'Valeria Núñez', 'valeria.nunez@uam.edu', 'est123', 'ESTUDIANTE', 1, 14),
('EST010', 'Andrés Molina', 'andres.molina@uam.edu', 'est123', 'ESTUDIANTE', 1, 9),
('24010850', 'Marcos Lagos', 'mlagosr@uamv.edu', '064211', 'ESTUDIANTE', 1,5);


INSERT INTO Retos (Titulo, Descripcion, Puntos, Dificultad, TipoValidacion, Activo, CreadoPor)
VALUES
('Recolecta botellas plásticas', 'Sube una foto mostrando botellas plásticas recolectadas para reciclaje.', 10, 'FACIL', 'HIBRIDA', 1, 1),
('Recolecta latas', 'Presenta evidencia de latas recolectadas para reciclaje.', 10, 'FACIL', 'HIBRIDA', 1, 1),
('Reúne papel reciclable', 'Sube una foto con hojas, cuadernos o papel reciclable.', 8, 'FACIL', 'HIBRIDA', 1, 1),
('Reúne cartón reutilizable', 'Presenta cartón limpio reutilizable o reciclable.', 8, 'FACIL', 'HIBRIDA', 1, 2),
('Usa botella reutilizable', 'Evidencia el uso de una botella reutilizable en la universidad.', 6, 'FACIL', 'IA_APOYO', 1, 2),
('Separa residuos reciclables', 'Muestra residuos separados por categoría.', 12, 'MEDIA', 'HIBRIDA', 1, 1),
('Recolecta una bolsa de residuos', 'Presenta evidencia de residuos recolectados en una bolsa.', 12, 'MEDIA', 'MANUAL', 1, 2),
('Limpia tu espacio de estudio', 'Sube evidencia de un espacio limpio y ordenado.', 10, 'MEDIA', 'MANUAL', 1, 1),
('Limpia un área pequeña del campus', 'Presenta evidencia de limpieza en una zona pequeña del campus.', 15, 'MEDIA', 'MANUAL', 1, 2),
('Entrega materiales reutilizables', 'Sube foto de materiales que pueden reutilizarse.', 10, 'FACIL', 'HIBRIDA', 1, 1),
('Participa en actividad ecológica', 'Evidencia tu participación en una actividad ecológica.', 20, 'ALTA', 'MANUAL', 1, 2),
('Apoya una jornada de limpieza', 'Sube evidencia de participación en una jornada organizada.', 20, 'ALTA', 'MANUAL', 1, 1);

INSERT INTO Insignias (Nombre, Descripcion, PuntosMinimos, IconoUrl, Activa)
VALUES
('Eco Novato', 'Primeros pasos en actividades ecológicas.', 10, NULL, 1),
('Reciclador Activo', 'Ha acumulado una buena cantidad de puntos reciclables.', 25, NULL, 1),
('Guardian Verde', 'Participación destacada en retos ecológicos.', 50, NULL, 1),
('Maestro del Reciclaje', 'Nivel alto de compromiso ambiental.', 80, NULL, 1),
('Leyenda Ecológica', 'Máximo nivel de reconocimiento ecológico.', 120, NULL, 1);

INSERT INTO Participaciones (IdUsuario, IdReto, Estado, FechaResolucion, ObservacionAdmin)
VALUES
(3, 1, 'APROBADO', GETDATE(), 'Evidencia válida'),
(3, 2, 'ENVIADO', NULL, NULL),
(4, 3, 'ACEPTADO', NULL, NULL),
(5, 1, 'APROBADO', GETDATE(), 'Buen trabajo'),
(6, 4, 'RECHAZADO', GETDATE(), 'La imagen no es clara'),
(7, 5, 'APROBADO', GETDATE(), 'Uso correcto de botella reutilizable'),
(8, 6, 'ENVIADO', NULL, NULL),
(9, 7, 'ACEPTADO', NULL, NULL),
(10, 8, 'APROBADO', GETDATE(), 'Espacio correctamente limpio'),
(11, 10, 'ENVIADO', NULL, NULL),
(12, 2, 'ACEPTADO', NULL, NULL);

INSERT INTO Evidencias (IdParticipacion, UrlImagen, EstadoValidacion, ResultadoIA, ConfianzaIA, EtiquetasDetectadas, ObservacionAdmin)
VALUES
(1, 'https://res.cloudinary.com/demo/image/upload/botellas1.jpg', 'APROBADA', 'COINCIDENCIA_ALTA', 92.50, 'botella, plastico, reciclaje', 'Aprobada correctamente'),
(2, 'https://res.cloudinary.com/demo/image/upload/latas1.jpg', 'PENDIENTE', 'REVISAR', 68.40, 'lata, metal', NULL),
(5, 'https://res.cloudinary.com/demo/image/upload/carton1.jpg', 'RECHAZADA', 'SOSPECHOSA', 35.20, 'papel', 'No coincide con el reto'),
(6, 'https://res.cloudinary.com/demo/image/upload/botella_reutilizable.jpg', 'APROBADA', 'COINCIDENCIA_ALTA', 88.10, 'botella, reusable', 'Correcta'),
(7, 'https://res.cloudinary.com/demo/image/upload/residuos_separados.jpg', 'PENDIENTE', 'REVISAR', 71.00, 'basura, reciclaje, bolsa', NULL),
(9, 'https://res.cloudinary.com/demo/image/upload/espacio_limpio.jpg', 'APROBADA', NULL, NULL, NULL, 'Aprobación manual'),
(10, 'https://res.cloudinary.com/demo/image/upload/materiales_reutilizables.jpg', 'PENDIENTE', 'COINCIDENCIA_MEDIA', 74.30, 'carton, papel, objetos', NULL);

INSERT INTO UsuarioInsignias (IdUsuario, IdInsignia)
VALUES
(3, 1),
(5, 1),
(7, 1),
(7, 2),
(9, 1),
(11, 1);


--Revision de retos activos
SELECT IdReto, Titulo, Activo, FechaInicio, FechaFin
FROM Retos
WHERE Activo = 1
AND GETDATE() BETWEEN FechaInicio AND FechaFin;


--Activacion de retos
UPDATE Retos
SET 
    Activo = 1,
    FechaInicio = GETDATE(),
    FechaFin = DATEADD(DAY, 7, GETDATE()),
    DuracionHoras = 168; 