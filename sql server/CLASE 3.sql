-- Utilicemos la base de datos
USE SKILL_BD_Escuela
GO
-- Tablas temporales
--Tabla temporal Local
SELECT *
INTO #Excel
FROM OPENROWSET(
'Microsoft.ACE.OLEDB.12.0',
'Excel 12.0; 
 Database=C:\Microsoft SQL Server\Utiles\Financial Sample.xlsx;
 HDR=YES',
 'SELECT * FROM [Sheet1$]'
) AS DatsoExcel
GO
-- VISUALIZAMOS LA TABLA TEMPORAL CREADA
SELECT * 
FROM #Excel
GO
--Tabla temporal global
SELECT *
INTO ##Excel
FROM OPENROWSET(
'Microsoft.ACE.OLEDB.12.0',
'Excel 12.0; 
 Database=C:\Microsoft SQL Server\Utiles\Financial Sample.xlsx;
 HDR=YES',
 'SELECT * FROM [Sheet1$]'
) AS DatsoExcel
GO
-- VISUALIZAMOS LA TABLA TEMPORAL CREADA
SELECT * 
FROM ##Excel
GO
--CTES
WITH PedidoPorProducto AS (
SELECT Segment AS Segmento,
	   Country AS Ciudad,
	   Product AS Producto,
	   [Units Sold] AS A,
	   [Sale Price] AS B
FROM ##Excel
)
SELECT A, Ciudad
FROM PedidoPorProducto
GO
--VISTAS
CREATE VIEW v_Ventas
AS
SELECT FirstName,
	   MiddleName,
	   LastName
FROM AdventureWorks2022.Person.Person
GO
--Utilizar la vista
SELECT *
FROM v_Ventas
GO
--JOIN
--INNER JOIN
SELECT PP.PhoneNumber AS NumeroTelefono,
	   PP.PhoneNumberTypeID AS TipoTelefono,
	   PNT.Name AS TipoTelefonoDescripcion,
	   P.FirstName,
	   P.MiddleName,
	   P.LastName
FROM AdventureWorks2022.Person.PersonPhone PP
INNER JOIN AdventureWorks2022.Person.Person P ON PP.BusinessEntityID=P.BusinessEntityID
INNER JOIN AdventureWorks2022.Person.PhoneNumberType PNT ON PP.PhoneNumberTypeID=PNT.PhoneNumberTypeID
/*
SELECT *
FROM AdventureWorks2022.Person.PhoneNumberType PP
*/
--LEFT JOIN
SELECT PP.PhoneNumber AS NumeroTelefono,
	   PP.PhoneNumberTypeID AS TipoTelefono,
	   PNT.Name AS TipoTelefonoDescripcion,
	   P.FirstName,
	   P.MiddleName,
	   P.LastName
FROM AdventureWorks2022.Person.PersonPhone PP
LEFT JOIN AdventureWorks2022.Person.Person P ON PP.BusinessEntityID=P.BusinessEntityID
LEFT JOIN AdventureWorks2022.Person.PhoneNumberType PNT ON PP.PhoneNumberTypeID=PNT.PhoneNumberTypeID
GO
-- LEFT => VA MOSTRAR TODO LOS DATOS DE LA TABLA IZQUIERDA
GO
-- RIGHT JOIN
SELECT PP.PhoneNumber AS NumeroTelefono,
	   PP.PhoneNumberTypeID AS TipoTelefono,
	   PNT.Name AS TipoTelefonoDescripcion,
	   P.FirstName,
	   P.MiddleName,
	   P.LastName
FROM AdventureWorks2022.Person.PersonPhone PP
RIGHT JOIN AdventureWorks2022.Person.Person P ON PP.BusinessEntityID=P.BusinessEntityID
RIGHT JOIN AdventureWorks2022.Person.PhoneNumberType PNT ON PP.PhoneNumberTypeID=PNT.PhoneNumberTypeID
GO
SELECT AdventureWorks2022.Person.PersonPhone.PhoneNumber AS NumeroTelefono,
	   AdventureWorks2022.Person.PersonPhone.PhoneNumberTypeID AS TipoTelefono,
	   AdventureWorks2022.Person.PhoneNumberType.Name AS TipoTelefonoDescripcion,
	   AdventureWorks2022.Person.Person.FirstName,
	   AdventureWorks2022.Person.Person.MiddleName,
	   AdventureWorks2022.Person.Person.LastName
FROM AdventureWorks2022.Person.PersonPhone 
RIGHT JOIN AdventureWorks2022.Person.Person ON AdventureWorks2022.Person.PersonPhone.BusinessEntityID=AdventureWorks2022.Person.Person.BusinessEntityID
RIGHT JOIN AdventureWorks2022.Person.PhoneNumberType  ON AdventureWorks2022.Person.PersonPhone.PhoneNumberTypeID=AdventureWorks2022.Person.PhoneNumberType.PhoneNumberTypeID
GO
-- FULL OUTER JOIN
SELECT AdventureWorks2022.Person.PersonPhone.PhoneNumber AS NumeroTelefono,
	   AdventureWorks2022.Person.PersonPhone.PhoneNumberTypeID AS TipoTelefono,
	   AdventureWorks2022.Person.PhoneNumberType.Name AS TipoTelefonoDescripcion,
	   AdventureWorks2022.Person.Person.FirstName,
	   AdventureWorks2022.Person.Person.MiddleName,
	   AdventureWorks2022.Person.Person.LastName
FROM AdventureWorks2022.Person.PersonPhone 
FULL OUTER JOIN AdventureWorks2022.Person.Person ON AdventureWorks2022.Person.PersonPhone.BusinessEntityID=AdventureWorks2022.Person.Person.BusinessEntityID
FULL OUTER JOIN AdventureWorks2022.Person.PhoneNumberType  ON AdventureWorks2022.Person.PersonPhone.PhoneNumberTypeID=AdventureWorks2022.Person.PhoneNumberType.PhoneNumberTypeID
GO
-- OUTER APPLY(COMO UTLIZANOD LEFT JOIN DINAMICO)
SELECT P.FirstName,
	   P.MiddleName,
	   P.LastName,
	   V.TipoTelefono,
	   V.NumeroTelefono,
	   T.TipoTelefonoDescripcion
FROM AdventureWorks2022.Person.Person P
OUTER APPLY(
	 SELECT PP.PhoneNumber AS NumeroTelefono,
	        PP.PhoneNumberTypeID AS TipoTelefono
	 FROM AdventureWorks2022.Person.PersonPhone AS PP
) AS V
OUTER APPLY(
	SELECT PNT.Name AS TipoTelefonoDescripcion
	FROM AdventureWorks2022.Person.PhoneNumberType PNT
) AS T
GO
--CROSS APPLY=EQUIVALENTE AL INNER JOIN
SELECT P.FirstName,
	   P.MiddleName,
	   P.LastName,
	   V.TipoTelefono,
	   V.NumeroTelefono,
	   T.TipoTelefonoDescripcion
FROM AdventureWorks2022.Person.Person P
CROSS APPLY(
	 SELECT PP.PhoneNumber AS NumeroTelefono,
	        PP.PhoneNumberTypeID AS TipoTelefono
	 FROM AdventureWorks2022.Person.PersonPhone AS PP
) AS V
CROSS APPLY(
	SELECT PNT.Name AS TipoTelefonoDescripcion
	FROM AdventureWorks2022.Person.PhoneNumberType PNT
) AS T
GO
-- CODIGO
-- SOLO ESTRUCTURA
-- SOLO DATOS
-- CODIGO Y ESTRUCTURA
GO
--DESADJUNTAR LA BASE DE DATOS
-- SEPARAR LA BASE DE DATOS
ALTER DATABASE SKILL_BD_Escuela
SET SINGLE_USER
WITH ROLLBACK IMMEDIATE
GO
EXECUTE sp_detach_db 'SKILL_BD_Escuela'
GO
--ADJUNTAR LA BASE DE DATOS
CREATE DATABASE SKILL_BD_Escuela 
ON (FILENAME='C:\Microsoft SQL Server\Utiles\DATA\MDF\SKILL_BD_Escuela.mdf'),
   (FILENAME='C:\Microsoft SQL Server\Utiles\DATA\LDF\SKILL_BD_Escuela_log.ldf')
FOR ATTACH
GO
-- FUNCIONES DE CONVERSION
-- CAST
SELECT ProductID,
	   Name,
	   ListPrice,
	   CAST(ListPrice AS VARCHAR(30))AS ListaPrecioTexto
FROM AdventureWorks2022.Production.Product
WHERE ListPrice >0
GO
--CONVERT
SELECT ProductID,
	   Name,
	   ListPrice,
	   SellEndDate AS Fecha,
	   CONVERT(VARCHAR(20),SellEndDate, 103) AS [FECHA(DDMMYY)],
	   CONVERT(VARCHAR(20),SellEndDate, 120) AS [FECHA(DDMMYY) HS]
FROM AdventureWorks2022.Production.Product
WHERE ListPrice >0 AND SellEndDate IS NOT NULL 
	AND  YEAR(SellEndDate)=2012
GO
-- OPERADORES
-- SUMA
SELECT SUM(ListPrice)
FROM AdventureWorks2022.Production.Product
WHERE ListPrice >0 AND SellEndDate IS NOT NULL 
GO
--AVG
SELECT AVG(ListPrice)
FROM AdventureWorks2022.Production.Product
WHERE ListPrice >0 AND SellEndDate IS NOT NULL 
GO
--MIN
SELECT MIN(ListPrice)
FROM AdventureWorks2022.Production.Product
WHERE ListPrice >0 AND SellEndDate IS NOT NULL 
GO
--MAX
SELECT MAX(ListPrice)
FROM AdventureWorks2022.Production.Product
WHERE ListPrice >0 AND SellEndDate IS NOT NULL 
GO
--MULPIPLICAR
SELECT (ListPrice * 5) Multiplicaciones
FROM AdventureWorks2022.Production.Product
WHERE ListPrice >0 AND SellEndDate IS NOT NULL 
GO
--RESTAR
SELECT (ListPrice - 10) Multiplicaciones
FROM AdventureWorks2022.Production.Product
WHERE ListPrice >0 AND SellEndDate IS NOT NULL 
GO
--DATOS AGRUPADOS
SELECT DISTINCT SUM(ListPrice) TOTAL,
	   SellEndDate AS Fecha	   
FROM AdventureWorks2022.Production.Product
GROUP BY SellEndDate,ListPrice
HAVING ListPrice >0 AND SellEndDate IS NOT NULL 
GO
SELECT DISTINCT COUNT(ListPrice) TOTAL,
	   SellEndDate AS Fecha	   
FROM AdventureWorks2022.Production.Product
GROUP BY SellEndDate
GO
--FUNCIONES AGREGADAS
--COUNT
SELECT COUNT(*)
FROM AdventureWorks2022.Production.Product
GO
--STDEV
SELECT STDEV(ListPrice) AS DesviacionMuestral
FROM AdventureWorks2022.Production.Product
GO
--STDEVP
SELECT STDEVP(ListPrice) AS DesviacionPobalcional
FROM AdventureWorks2022.Production.Product
GO
--VAR
SELECT VAR(ListPrice) AS VarianzaMuestral
FROM AdventureWorks2022.Production.Product
GO
--VARP
SELECT VARP(ListPrice) AS VarianzaPoblacional
FROM AdventureWorks2022.Production.Product
GO
-- PIVOT
SELECT *
FROM (
SELECT YEAR(OrderDate) AS Año,
	   TotalDue
FROM AdventureWorks2022.Sales.SalesOrderHeader
) AS DatosVentas
PIVOT(
	SUM(TotalDue)
	FOR Año IN([2011],[2012],[2013],[2014],[2015])
) AS TablaPivot
GO
--UNPIVOT
SELECT TotalDue,
	   Año
FROM (
SELECT YEAR(OrderDate) AS Año,
	   TotalDue
FROM AdventureWorks2022.Sales.SalesOrderHeader
) AS DatosVentas
PIVOT(
	SUM(TotalDue)
	FOR Año IN([2011],[2012],[2013],[2014],[2015])
) AS TablaPivot
UNPIVOT(
TotalDue
	FOR Año IN([2011],[2012],[2013],[2014],[2015])
) AS TablaDesnormalizada
GO
--PIVOT DINAMICO
DECLARE @Columns NVARCHAR(MAX),
	    @query NVARCHAR(MAX)
SELECT @Columns = COALESCE(@Columns + ', ','') + 
QUOTENAME(YEAR(OrderDate))
FROM AdventureWorks2022.Sales.SalesOrderHeader
GROUP BY YEAR(OrderDate)
ORDER BY YEAR(OrderDate);
SET @query='SELECT *
		    FROM (
				SELECT YEAR(OrderDate) AS Año,
					   TotalDue
				FROM AdventureWorks2022.Sales.SalesOrderHeader
				) AS DatosVenta
				PIVOT(
					SUM(TotalDue)
					FOR Año IN('+ @Columns +')
				) AS TablaPivot;'
EXECUTE sp_executesql @query

/*
Mens. 8120, Nivel 16, Estado 1, Línea 290
La columna 'AdventureWorks2022.Sales.SalesOrderHeader.TotalDue' de la lista de selección no es válida, porque no está contenida en una función de agregado ni en la cláusula GROUP BY.

Hora de finalización: 2025-10-29T21:34:56.1455466-05:00

*/
GO
--UNPIVOT DINAMICO
DECLARE @Columns NVARCHAR(MAX),
	    @query NVARCHAR(MAX)
SELECT @Columns = COALESCE(@Columns + ', ','') + 
QUOTENAME(YEAR(OrderDate))
FROM AdventureWorks2022.Sales.SalesOrderHeader
GROUP BY YEAR(OrderDate)
ORDER BY YEAR(OrderDate);
SET @query='SELECT *
		    FROM (
				SELECT YEAR(OrderDate) AS Año,
					   TotalDue
				FROM AdventureWorks2022.Sales.SalesOrderHeader
				) AS DatosVenta
				PIVOT(
					SUM(TotalDue)
					FOR Año IN('+ @Columns +')
				) AS TablaPivot
				UNPIVOT(
				TotalDue FOR Año IN('+ @Columns +')
				) AS TablaUnPivot'
EXECUTE sp_executesql @query

/*
Mens. 8120, Nivel 16, Estado 1, Línea 290
La columna 'AdventureWorks2022.Sales.SalesOrderHeader.TotalDue' de la lista de selección no es válida, porque no está contenida en una función de agregado ni en la cláusula GROUP BY.

Hora de finalización: 2025-10-29T21:34:56.1455466-05:00

*/
-- INDICES
SELECT LastName,
	   FirstName,
	   MiddleName
FROM AdventureWorks2022.Person.Person
WHERE LastName='Achong'
GO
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

CONTROLES DE ERROR
FUNCIONES DE CADENA
FUNCIONES DE FECHA




