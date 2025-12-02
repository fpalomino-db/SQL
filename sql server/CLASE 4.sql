--INDICE NONCLUSTERED
CREATE NONCLUSTERED INDEX ix_Persona_Apellido
ON AdventureWorks2022.Person.Person(LastName)
GO
--INDICE CLUSTERED
CREATE CLUSTERED INDEX ix_Persona_Nombre
ON AdventureWorks2022.Person.Person(FirstName)
GO
--eliminar indice
DROP INDEX ix_Persona_Apellido
ON AdventureWorks2022.Person.Person
GO
SELECT * 
FROM AdventureWorks2022.Person.Person
GO
-- EJECUTAR CONSULTA CON INDICE ACTIVO
SET STATISTICS IO, TIME OFF
SELECT LastName,
	   MiddleName,
	   FirstName
FROM AdventureWorks2022.Person.Person
WHERE FirstName='A'
GO
SET STATISTICS IO, TIME OFF
-- EJECUTA SIN INDICE ESTA CONSULTA
SELECT LastName,
	   MiddleName,
	   FirstName
FROM AdventureWorks2022.Person.Person
WHERE FirstName='A'
GO
-- CONTROLES DE ERROR
BEGIN
	INSERT INTO Maestra.T_Sexo(IdSexo,Descripcion)
	VALUES(2,'GENARO')
	PRINT 'Código de error:' + CAST(@@ERROR AS VARCHAR(15))
END
/*
Mens. 544, Nivel 16, Estado 1, Línea 34
No se puede insertar un valor explícito
en la columna de identidad de la tabla 
'T_Sexo' cuando IDENTITY_INSERT es OFF.
*/
CREATE TABLE SexoActuales(
IdSexo INT IDENTITY(1,1),
Descripcion VARCHAR(20) UNIQUE,
Estado BIT DEFAULT (1),
FechaCreacion DATETIME DEFAULT GETDATE()
)
GO
-- flujo
INSERT INTO SexoActuales(Descripcion)
VALUES('Femenino')

DECLARE @Error INT
SET @Error = @@ERROR

IF @Error <> 0
	PRINT 'Ocurrio un error al insertar registros';;
ELSE
	PRINT 'Inserto correctamente';	
GO
/*
Mens. 2627, Nivel 14, Estado 1, Línea 52
Infracción de la restricción
UNIQUE KEY 'UQ__SexoActu__92C53B6C3CC765B2'.
No se puede insertar una clave duplicada en el objeto 
'dbo.SexoActuales'. El valor de la clave duplicada es (Masculino).
Se terminó la instrucción.
Inserto correctamente
*/
--VISUALIZAR REGISTROS
SELECT * FROM SexoActuales
GO
--TRY CATCH BÁSICO
BEGIN TRY
	SELECT 10/5
END TRY
BEGIN CATCH
	PRINT 'La Operación esta mal'
END CATCH
GO
BEGIN TRY
	SELECT 1/0
END TRY
BEGIN CATCH
	SELECT ERROR_NUMBER() AS Numero,
		   ERROR_SEVERITY() AS Severidad,
		   ERROR_STATE() AS Estado,
		   ERROR_PROCEDURE() AS Procedimientos,
		   ERROR_LINE() AS Linea,
		   ERROR_MESSAGE() AS Mensaje
END CATCH
GO
--Que pasa si existen mas de una sentencia SQL
BEGIN TRY
	SELECT 10/5
	SELECT 1/0
	PRINT 'Se ejcuto correctamente'
END TRY
BEGIN CATCH
	PRINT 'La Operación esta mal'
END CATCH
GO
BEGIN TRY
	SELECT 10/5 AS [RESULTADO A]
	SELECT 10/0 AS [RESULTADO B]
	SELECT 100/90 AS [RESULTA C]
END TRY
BEGIN CATCH
	PRINT 'La Operación esta mal'
END CATCH
GO
BEGIN TRY
	SELECT 10/0
END TRY
BEGIN CATCH
	PRINT 'Mensaje de error:' + ERROR_MESSAGE()
	PRINT 'Numero Error:' + CAST(ERROR_NUMBER() AS VARCHAR(20))
	PRINT 'Líea de error:' + CAST(ERROR_LINE() AS VARCHAR(15))
END CATCH
GO
-- FUNCIONES DE CADENA
-- LEN.- VER LA LONGITUD DE UNA CADENA
SELECT TOP 10 FirstName,
	   LEN(FirstName) AS TotalCaracteres
FROM AdventureWorks2022.Person.person
GO
SELECT LEN('Hola Mundo, Estamos en Skill Centro de capacitación')
GO
-- CHARINDEX.- DEVOLVER LA UBICACION DE UNA SUBCADENA
SELECT 
CHARINDEX('Skill','Hola Mundo, Estamos en Skill Centro de capacitación')
GO
-- LEFT RIGTH.- obtener caracteres de izquiera y derecha
SELECT 
LEFT('Hola Mundo,
      Estamos en 
	  Skill Centro
	  de capacitación',11)
GO
SELECT 
RIGHT('Hola Mundo,
      Estamos en 
	  Skill Centro
	  de capacitación',12)
GO
-- substring.- Extrae prte de una cadena
SELECT 
SUBSTRING('Hola Mundo,
      Estamos en 
	  Skill Centro
	  de capacitación',6,5)
GO
--UPPER.- CONVRIT MAYUSCULAS
SELECT UPPER('Hola Mundo,
      Estamos en 
	  Skill Centro
	  de capacitación')
GO
-- LOWER.- MINUSCULA
SELECT LOWER('Hola Mundo,
      Estamos en 
	  Skill Centro
	  de capacitación')
GO
-- REPLACE.- REEMPLAZA TEXT UNA CADEMA
SELECT REPLACE('Hola Mundo',
               'Mundo',
			   'SQL Server')
GO
-- LTRIM Y RTRIM.- ELIMINIAR ESPACIOS EN IZQUIERDA Y DERECHA
SELECT LTRIM('    Hola Mundo')
GO
--Hola Mundo
SELECT RTRIM('Hola Mundo     ')
GO
--QUITR ESPACION EN AMBOS LADOS CON TRIM
SELECT TRIM('    Hola Mundo     ')
SELECT ('    Hola Mundo     ')

GO
-- Hola Mundo
-- Hola Mundo     
GO
--CONCAT.- UNIR CADEMAS PALABRAS
SELECT FirstName,
	   MiddleName,
	   LastName,
	   (FirstName+' '+MiddleName+' '+LastName) AS NombresCompletos,
	   CONCAT(FirstName,' ',MiddleName,' ',LastName) AS NombresCompletos
FROM AdventureWorks2022.Person.Person
GO
--CONTAR CON LEN LOS CARACTERES QUE TIENE LA PALABRA
SELECT LEN('    Hola Mundo')
GO
--CONTAR TDO
SELECT DATALENGTH('    Hola Mundo          ')
GO
-- FUNCIONES DE FECHA
SELECT GETDATE() FechaActual,
	   DATENAME(WEEKDAY, GETDATE()) AS NombreDia,
	   DAY(GETDATE()) AS Dia,
	   DATENAME(MONTH, GETDATE()) AS NombreMes,
	   YEAR(GETDATE()) AS Año
GO
/*SCRIPT CHRISTIAN*/
DECLARE @frase2 NVARCHAR(256) = '        Esta cadena tiene espacios a la derecha y a la izquierda      '
PRINT 'FRASE : [' + @frase2 + ']';
PRINT '         1234567890123456789012345678901234567890123456789012345678901234567890'
PRINT 'Cant. caracteres : ' + CAST(LEN(@frase2) AS nvarchar(10))
PRINT 'Cant. caracteres : ' + CAST(DATALENgTH(@frase2) AS nvarchar(10))
GO
-- Operador LIKE
SELECT FirstName,
	   MiddleName,
	   LastName,
	   (FirstName+' '+MiddleName+' '+LastName) AS NombresCompletos,
	   CONCAT(FirstName,' ',MiddleName,' ',LastName) AS NombresCompletos
FROM AdventureWorks2022.Person.Person
WHERE FirstName LIKE 'Ta%'
GO
--buscar la letra n en la tercera posición
SELECT FirstName,
	   MiddleName,
	   LastName,
	   (FirstName+' '+MiddleName+' '+LastName) AS NombresCompletos,
	   CONCAT(FirstName,' ',MiddleName,' ',LastName) AS NombresCompletos
FROM AdventureWorks2022.Person.Person
WHERE FirstName LIKE '__n%'
GO
--buscar la letra n en la tercera posición
SELECT FirstName,
	   MiddleName,
	   LastName,
	   (FirstName+' '+MiddleName+' '+LastName) AS NombresCompletos,
	   CONCAT(FirstName,' ',MiddleName,' ',LastName) AS NombresCompletos
FROM AdventureWorks2022.Person.Person
WHERE FirstName LIKE '_____'
GO
--me busque letra tanto a y u
--buscar la letra n en la tercera posición
SELECT FirstName,
	   MiddleName,
	   LastName,
	   (FirstName+' '+MiddleName+' '+LastName) AS NombresCompletos,
	   CONCAT(FirstName,' ',MiddleName,' ',LastName) AS NombresCompletos
FROM AdventureWorks2022.Person.Person
WHERE FirstName LIKE '[At]_____'
GO
-- CASE
SELECT NAME,
	   (CASE NAME WHEN 'Adjustable Race' THEN 'Docente'
	              WHEN 'Bearing Ball' THEN 'Alumno'
        ELSE 'No Tiene nombre' END
	   ) AS CambioNombre
FROM AdventureWorks2022.Production.Product
--WHERE Name IN('Adjustable Race',
--'Bearing Ball')
GO
--CURSORES 
--DECLARA VARIABLES
DECLARE @Codigo INT,
	    @PrimerNombre VARCHAR(60),
		@SegundoNombre VARCHAR(60),
		@Apellido VARCHAR(60)
-- Declara mi cursor
DECLARE Cursor_Persona CURSOR FOR 
						SELECT TOP 10 BusinessEntityID,
							   FirstName,
							   MiddleName,
							   LastName
						FROM AdventureWorks2022.Person.Person
						ORDER BY BusinessEntityID ASC
--APERTURAR MI CURSOR
OPEN Cursor_Persona
--OBTENER LA PRIMER FILA
FETCH NEXT FROM Cursor_Persona INTO @Codigo,
	                                @PrimerNombre,
									@SegundoNombre,
									@Apellido
--CICLIO DE RECORRIDO DESDE LA FILA
WHILE @@FETCH_STATUS =0
BEGIN
	PRINT 'El codigo es:' + CAST(@Codigo AS VARCHAR(15))+
	      'El Primer Nombre es:' + @PrimerNombre +
		  'El Segundo Nombre es:' + @SegundoNombre +
		  'El Apellido es:' + @Apellido
--OBTENER LA PRIMERA FILA
FETCH NEXT FROM Cursor_Persona INTO @Codigo,
	                                @PrimerNombre,
									@SegundoNombre,
									@Apellido
END
--cierre y libera el cursor
CLOSE Cursor_Persona
DEALLOCATE Cursor_Persona
GO
--Func.SISTEMA 
SELECT GETDATE() AS FECHA
SELECT @@VERSION AS VERSION
SELECT @@SERVERNAME AS NOMBRESERVIDOR
SELECT @@SERVICENAME AS NOMBRESERVICIO
GO
--PROC.ALMAC, 

SELECT * FROM Maestra.T_Sexo

CREATE PROCEDURE sp_Inserta_T_Sexo
@Descripcion VARCHAR(20)
AS
BEGIN
	INSERT INTO Maestra.T_Sexo(Descripcion)
	VALUES(@Descripcion)
END
GO
--UTILIZAR 
EXECUTE sp_Inserta_T_Sexo 'Femenino'
GO
-- TRIGGERS 
-- CREAR TABLA
CREATE TABLE T_Auditoria_T_Sexo
(
IdAuditoria INT IDENTITY(1,1) PRIMARY KEY,
IdSexo INT,
FechaInsercion DATE  DEFAULT GETDATE()
)
GO
--CREO EL TRIGGER
CREATE TRIGGER trg_Audita_T_Se xo
ON Maestra.T_Sexo
AFTER INSERT
	AS BEGIN
		INSERT INTO T_Auditoria_T_Sexo(IdSexo)
		SELECT IdSexo
		FROM Inserted
	END
GO
-- VERIFCAR 
SELECT * FROM T_Auditoria_T_Sexos
GO
--XML 
SELECT FirstName,
	   MiddleName,
	   LastName,
	   CONCAT(FirstName,' ',MiddleName,' ',LastName) AS NombresCompletos
FROM AdventureWorks2022.Person.Person
FOR XML AUTO, ROOT('Persona'),ELEMENTS
GO
--JSON 
SELECT FirstName,
	   MiddleName,
	   LastName,
	   CONCAT(FirstName,' ',MiddleName,' ',LastName) AS NombresCompletos
FROM AdventureWorks2022.Person.Person
FOR JSON AUTO, ROOT('Persona')
GO
-- OPENROWSET 
--BULK 
BULK INSERT Maestra.T_Sexo
FROM 'C:\Microsoft SQL Server\Utiles\Financial Sample.csv';--'CSV,TXT'
WITH (
FIELDTERMINATOR=',',
ROWTERMINATOR='\n',
FIRSTROW=2
)
-- JOB
