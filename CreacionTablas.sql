CREATE DATABASE EcoRetosDB;
USE EcoRetosDB;


CREATE TABLE Usuarios (
    IdUsuario INT IDENTITY(1,1) PRIMARY KEY,
    CIF VARCHAR(20) NOT NULL UNIQUE,
    NombreCompleto VARCHAR(150) NOT NULL,
    CorreoInstitucional VARCHAR(150) NULL,
    ContrasenaHash VARCHAR(255) NOT NULL,
    Rol VARCHAR(20) NOT NULL CHECK (Rol IN ('ESTUDIANTE', 'ADMINISTRADOR')),
    Activo BIT NOT NULL DEFAULT 1,
    PuntosTotales INT NOT NULL DEFAULT 0,
    FechaCreacion DATETIME NOT NULL DEFAULT GETDATE()
);

CREATE TABLE Retos (
    IdReto INT IDENTITY(1,1) PRIMARY KEY,
    Titulo VARCHAR(120) NOT NULL,
    Descripcion VARCHAR(300) NOT NULL,
    Puntos INT NOT NULL,
    Dificultad VARCHAR(20) NOT NULL CHECK (Dificultad IN ('FACIL', 'MEDIA', 'ALTA')),
    TipoValidacion VARCHAR(20) NOT NULL CHECK (TipoValidacion IN ('MANUAL', 'IA_APOYO', 'HIBRIDA')),
    Activo BIT NOT NULL DEFAULT 1,
    FechaCreacion DATETIME NOT NULL DEFAULT GETDATE(),
    CreadoPor INT NOT NULL,
    FOREIGN KEY (CreadoPor) REFERENCES Usuarios(IdUsuario)
);

ALTER TABLE Retos
ADD FechaInicio DATETIME NULL,
    FechaFin DATETIME NULL,
    DuracionHoras INT NULL;

UPDATE Retos
SET FechaInicio = GETDATE(),
    DuracionHoras = 24,
    FechaFin = DATEADD(HOUR, 24, GETDATE())
WHERE FechaInicio IS NULL;

CREATE TABLE Participaciones (
    IdParticipacion INT IDENTITY(1,1) PRIMARY KEY,
    IdUsuario INT NOT NULL,
    IdReto INT NOT NULL,
    FechaAceptacion DATETIME NOT NULL DEFAULT GETDATE(),
    Estado VARCHAR(20) NOT NULL CHECK (Estado IN ('ACEPTADO', 'ENVIADO', 'APROBADO', 'RECHAZADO')),
    FechaResolucion DATETIME NULL,
    ObservacionAdmin VARCHAR(300) NULL,
    FOREIGN KEY (IdUsuario) REFERENCES Usuarios(IdUsuario),
    FOREIGN KEY (IdReto) REFERENCES Retos(IdReto)
);

CREATE TABLE Evidencias (
    IdEvidencia INT IDENTITY(1,1) PRIMARY KEY,
    IdParticipacion INT NOT NULL,
    UrlImagen VARCHAR(500) NOT NULL,
    FechaSubida DATETIME NOT NULL DEFAULT GETDATE(),
    EstadoValidacion VARCHAR(20) NOT NULL CHECK (EstadoValidacion IN ('PENDIENTE', 'PREVALIDADA', 'APROBADA', 'RECHAZADA')),
    ResultadoIA VARCHAR(50) NULL,
    ConfianzaIA DECIMAL(5,2) NULL,
    EtiquetasDetectadas VARCHAR(300) NULL,
    ObservacionAdmin VARCHAR(300) NULL,
    FOREIGN KEY (IdParticipacion) REFERENCES Participaciones(IdParticipacion)
);

CREATE TABLE Insignias (
    IdInsignia INT IDENTITY(1,1) PRIMARY KEY,
    Nombre VARCHAR(100) NOT NULL,
    Descripcion VARCHAR(250) NOT NULL,
    PuntosMinimos INT NOT NULL,
    IconoUrl VARCHAR(500) NULL,
    Activa BIT NOT NULL DEFAULT 1
);

CREATE TABLE UsuarioInsignias (
    IdUsuarioInsignia INT IDENTITY(1,1) PRIMARY KEY,
    IdUsuario INT NOT NULL,
    IdInsignia INT NOT NULL,
    FechaAsignacion DATETIME NOT NULL DEFAULT GETDATE(),
    FOREIGN KEY (IdUsuario) REFERENCES Usuarios(IdUsuario),
    FOREIGN KEY (IdInsignia) REFERENCES Insignias(IdInsignia)
);

ALTER TABLE Participaciones
ADD CONSTRAINT UQ_Usuario_Reto UNIQUE (IdUsuario, IdReto);
