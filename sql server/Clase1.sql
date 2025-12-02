--COMENTAR LINEA
/*COMENTAR 
PARRAFO*/
-- VERSION
SELECT @@VERSION
GO
/*VISUALIZAR UN ARCHIVO DE EXCEL 
EN MICROSOFT SQL SERVER

SABER EL NOMBE DE LA HOJA: Sheet1
sABER LA DIRECCIÒN DONDE SE ENCUENTRA EL ARCHIVOS.
C:\Microsoft SQL Server\Utiles\Financial Sample.xlsx
*/ 
SELECT *
FROM OPENROWSET(
'Microsoft.ACE.OLEDB.12.0',
'Excel 12.0; 
 Database=C:\Microsoft SQL Server\Utiles\Financial Sample.xlsx;
 HDR=YES',
 'SELECT * FROM [Sheet1$]'
) AS DatsoExcel
GO
/*
Mens. 15281, Nivel 16, Estado 1, Línea 14
SQL Server bloqueó el acceso a STATEMENT 
'OpenRowset/OpenDatasource' del componente 
'Ad Hoc Distributed Queries' porque este
componente está desactivado como parte de
la configuración de seguridad de este servidor. 
Un administrador del sistema puede habilitar 
el uso de 'Ad Hoc Distributed Queries' 
mediante sp_configure. Para obtener más 
información acerca de cómo habilitar 
'Ad Hoc Distributed Queries', busque 
'Ad Hoc Distributed Queries' en los 
Libros en pantalla de SQL Server.

Hora de finalización: 2025-10-27T20:47:33.8651314-05:00
*/
--CONFIGURAR Ad Hoc Distributed Queries
--LISTAR LOS PROVEEDORES DE OBJETOS INSTALADO
EXECUTE sys.sp_enum_oledb_providers
GO
--CONFIGURACIÓN DEL PROVEEDOR SOLICTADO
EXEC sp_configure 'Show Advanced', 1
RECONFIGURE
GO
--
EXEC master.dbo.sp_MSset_oledb_prop
N'Microsoft.ACE.OLEDB.12.0',
N'AllowInProcess', 1
GO
--
EXEC master.dbo.sp_MSset_oledb_prop
N'Microsoft.ACE.OLEDB.12.0',
N'DynamicParameters', 1
GO
--Ad Hoc Distributed
EXEC sp_configure 'Ad Hoc Dis', 1
RECONFIGURE
GO
/*
RESTAURAR UNA BASE DE DATOS EN SQL SERVER
DIRECCION DEL ARCHIVO=C:\Microsoft SQL Server\Utiles\AdventureWorks2022.bak
NOMBRE DE LA BASE DE DATOS=AdventureWorks2022
*/
--01 TENGO ASEGURAME QUE NO ESTE NINGUN USUO CONETADO
--01.01.- UBICARNOS EN LA BASE DE DATOS MASTER
USE master
GO
--01.02.- DESCONECTA LOS USUARIOS
ALTER DATABASE AdventureWorks2022
SET SINGLE_USER
WITH ROLLBACK IMMEDIATE
RESTORE DATABASE AdventureWorks2022
FROM DISK =N'C:\Microsoft SQL Server\Utiles\AdventureWorks2022.bak'
WITH FILE = 1,
NOUNLOAD,
REPLACE,
STATS=5
GO
--ELIMINAR LA BASE DE DATOS
DROP DATABASE AdventureWorks2022
GO
--RESTAURAR BASE DE DATOS CON DIFERENTE NOMBRE
RESTORE DATABASE AdventureWorks2022_36
FROM DISK =N'C:\Microsoft SQL Server\Utiles\AdventureWorks2022.bak'
WITH FILE = 1,
NOUNLOAD,
REPLACE,
STATS=5
GO
/*
VISUALIZAR TODAS LAS TABLAS QUE 
SE ENCUENTRAN EN LA BASE DE DATOS 
AdventureWorks2022
*/
--USAR LA BD AdventureWorks2022
USE AdventureWorks2022_36
GO
--SELECCIONAR
SELECT *
FROM sys.tables
GO
--VER ESQUEMAS
SELECT *
FROM sys.schemas
GO
--VER LAS BASE DE DATOS
SELECT * 
FROM sys.sysdatabases
GO
-- BACKUP FULL
BACKUP DATABASE AdventureWorks2022_36
TO DISK=N'C:\Microsoft SQL Server\Utiles\BACKUP\FULL\AdventureWorks2022.BAK'
WITH NOFORMAT,
NOINIT,
NAME=N'AdventureWorks2022 Copia de seguridad Completa',
SKIP,
NOREWIND,
NOUNLOAD,
STATS=10,
CHECKSUM
GO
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
TO DISK=N'C:\Microsoft SQL Server\Utiles\BACKUP\FULL\AdventureWorks2022_TRASACCIONAL.trn'
WITH NOFORMAT,
INIT,
NAME=N'AdventureWorks2022 Copia de seguridad Transaccional',
SKIP,
/*
name	dbid	sid	mode	status	status2	crdate	reserved	category	cmptlevel	filename	version
master	1	0x01	0	65544	1090520064	2003-04-08 09:13:36.390	1900-01-01 00:00:00.000	0	160	C:\Program Files\Microsoft SQL Server\MSSQL16.MSSQLSERVER\MSSQL\DATA\master.mdf	957
tempdb	2	0x01	0	65544	1090520064	2025-10-27 20:20:07.433	1900-01-01 00:00:00.000	0	160	C:\Program Files\Microsoft SQL Server\MSSQL16.MSSQLSERVER\MSSQL\DATA\tempdb.mdf	957
model	3	0x01	0	65536	1090519040	2003-04-08 09:13:36.390	1900-01-01 00:00:00.000	0	160	C:\Program Files\Microsoft SQL Server\MSSQL16.MSSQLSERVER\MSSQL\DATA\model.mdf	957
msdb	4	0x01	0	65544	1627390976	2022-10-08 06:31:57.550	1900-01-01 00:00:00.000	0	160	C:\Program Files\Microsoft SQL Server\MSSQL16.MSSQLSERVER\MSSQL\DATA\MSDBData.mdf	957
AdventureWorks2022_36	5	0x01	0	65544	1971400704	2025-10-27 21:13:23.673	1900-01-01 00:00:00.000	0	160	C:\Program Files\Microsoft SQL Server\MSSQL16.MSSQLSERVER\MSSQL\DATA\AdventureWorks2022.mdf	957

*/
ALTER DATABASE AdventureWorks2022_36
SET RECOVERY FULL

BACKUP SOLO COPIA
C:\Microsoft SQL Server\Utiles\BACKUP\SOLO COPIA

BACKUP COMPRIMIDO
C:\Microsoft SQL Server\Utiles\BACKUP\COMPRIMIDO
