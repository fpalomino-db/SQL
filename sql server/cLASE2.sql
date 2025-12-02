-- BACKUP DIFERENCIAL
BACKUP DATABASE AdventureWorks2022_36
TO DISK=N'C:\Microsoft SQL Server\Utiles\BACKUP\FULL\AdventureWorks2022_DIFERENCIAL.trn'
WITH DIFFERENTIAL,
NOFORMAT,
INIT,
NAME=N'AdventureWorks2022 Copia de seguridad Diferencial',
SKIP,
NOREWIND,
NOUNLOAD,
STATS=15,
CHECKSUM
GO
-- BACKUP TRANSACCIONAL
BACKUP LOG AdventureWorks2022_36
TO DISK=N'C:\Microsoft SQL Server\Utiles\BACKUP\TRANSACCIONAL\AdventureWorks2022_TRASACCIONAL.trn'
WITH NOFORMAT,
INIT,
NAME=N'AdventureWorks2022 Copia de seguridad Transaccional',
SKIP,
NOREWIND,
NOUNLOAD,
STATS=5,
CHECKSUM
GO
-- BACKUP SOLO COPIA
BACKUP DATABASE AdventureWorks2022_36
TO DISK = N'C:\Microsoft SQL Server\Utiles\BACKUP\SOLO COPIA\AdventureWorks2022_SOLO_COPIA.BAK'
WITH COPY_ONLY, -- DE SOLO COPIA
NOFORMAT,       -- NO ME REFORMATEA EL MEDI(DESTINO .BAK)
INIT,           -- INICIA LA COPIA DE SEGURDAD SOBREESCRIBIENDO BACKUP EXISTENTE
NAME=N'AdventureWorks2022_36 Es una copia de seguridad de solo copia',  -- DESCRIPCION
SKIP,           -- OMITIR LA COMPRAOBACION 
NOREWIND,       -- MANTENDIR EL DISPOSITO O UNIDAD DE ABIERTA O LISTO
NOUNLOAD,       -- ASEGURA QUE NO SE DESCONCTA EL DISPOSITIVO SI EN CASO SE ESTA GENERANDO EL BAKUP
STATS=10,       -- PROGRESO DE 10 EN 10
CHECKSUM        -- VERIFICAR EL ALMACENAMIENTO ESPACIO  
GO
-- BACKUP DE TRANSACCIONES(LOG)
BACKUP LOG AdventureWorks2022_36
TO DISK = N'C:\Microsoft SQL Server\Utiles\BACKUP\SOLO COPIA\AdventureWorks2022_SOLO_COPIA.BAK'
GO
-- BACKUP COMPRIMIDO
BACKUP DATABASE AdventureWorks2022_36
TO DISK=N'C:\Microsoft SQL Server\Utiles\BACKUP\COMPRIMIDO\AdventureWorks2022_Comprimida.BAK'
WITH NOFORMAT,
NOINIT,
NAME=N'AdventureWorks2022 Copia de seguridad Completa Comprimida',
SKIP,
NOREWIND,
NOUNLOAD,
STATS=10,
CHECKSUM,
COMPRESSION
GO
--RESTAURAR BACKUP COMPRIMIDO
RESTORE DATABASE AdventureWorks2022
FROM DISK =N'C:\Microsoft SQL Server\Utiles\BACKUP\COMPRIMIDO\AdventureWorks2022_Comprimida.BAK'
WITH FILE = 1,
NOUNLOAD,
REPLACE,
STATS=5
GO

CREATE DATABASE SKILL_BD_Escuela

GO
-- TABLAS
USE SKILL_BD_Escuela
GO
CREATE TABLE Raffa
(
Nombre VARCHAR(60),
Fecha DATETIME DEFAULT GETDATE()
)
GO
-- INSERTAR REGISTROS 
INSERT INTO Raffa VALUES('Rafael','2025-10-28')
INSERT INTO Raffa(Nombre) VALUES('Christian')
GO
--VERIFICAR REGISTROS
SELECT * FROM Raffa
GO

--CREAR ESQUEMAS
CREATE SCHEMA Administracion
GO
CREATE TABLE Administracion.T_Roles
(
IdRol INTEGER PRIMARY KEY IDENTITY(1,1),
Nombre VARCHAR(30) NOT NULL UNIQUE,
Descripcion VARCHAR(150) NULL, 
Estado BIT default 1,
FechaCreacion DATETIME DEFAULT GETDATE()
)
--INSERTAR REGISTROS
INSERT INTO Administracion.T_Roles(Nombre,
                                   Descripcion
                                   )
VALUES('Administrador','Acceso total al sistema y gestion completa de usuarios, permisos y configuraciones'),
      ('Supervisor','Validar la información'),
      ('Operador','Operaciones diarias'),
      ('Analista','Acceder al modulo de gestion de tipo de roles'),
      ('Invitado','Muestre reportes')
GO
--VER INSERTADO
SELECT *, 
       LEN(Descripcion) as Totalcaracteres
FROM Administracion.T_Roles
GO

CREATE TABLE T_Permiso(
IdPermiso INT IDENTITY(1,1),
Nombre VARCHAR(60) NOT NULL UNIQUE,
Descripcion VARCHAR(200),
Estado BIT DEFAULT(1),
FechaCreacion DATETIME DEFAULT GETDATE()
CONSTRAINT PK_IdPermiso PRIMARY KEY(IdPermiso)
)
GO
--TRANSFERIR LA TABLA PERMISO AL ESQUEMA ADMINISTRACION
ALTER SCHEMA Administracion TRANSFER T_Permiso
GO
--INSERTAR REGISTRO DE PERMISO
INSERT Administracion.T_Permiso(Nombre,Descripcion)
VALUES('Ver usuarios','Permitir lista de usuarios'),
      ('Crear Usuarios','Permite crear/registrar neuvos usuarios'),
      ('Editar Usuarios','Permite modificar los usuarios'),
      ('Eliminar Usuarios','Permite desactivar usuarios'),
      ('Ver reportes','Acceso a reportes y estadisticas del sistema'),
      ('Administrar Roles','Permite crear o asignar roles')
GO
CREATE TABLE T_Usuario
(

)
CREATE SCHEMA RecursosHumanos
T_Persona
T_Alumno
T_Profesor
CREATE SCHEMA Maestra
T_Sexo
T_TipoDocumento
T_Seccion
T_Cursos
T_Grado
CREATE SCHEMA Transaccional
T_Asistencia
T_Notas
