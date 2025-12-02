-- Crear el tablespace(Windows)
CREATE TABLESPACE tsp_Tienda_Online
OWNER postgres
LOCATION 'C:\\GestionBaseDatos\\PostgreSQL\\TableSpace';

-- Crear el tablespace(Linux)
CREATE TABLESPACE tsp_Tienda_Online
OWNER postgres
LOCATION '/var/lib/Postgresql/TableSpace/tsp_Tienda_Online';

/*
TablesSpace en MySQL

-- Crear Tablespace
CREATE TABLESPACE ts1
ADD DATAFILE 'C:/GestionBaseDatos/PostgreSQL/TableSpace'

-- CREAR LA TABLA
CREATE TABLE Lenovo(
Id INT PRIMARY KEY,
Nombre VARCHAR(50)
) TABLESPACE ts1
*/


/*
ERROR:  no se pudo definir los permisos del directorio «C:/Program Files/TableSpace»: Permission denied 

SQL state: 42501
*/
-- crear la base de datos
-- Verificar que no exista, si existe eliminar
DROP DATABASE IF EXISTS Tienda_online;

-- Veriquen terminemos uso de la base de datos
SELECT datname,
	   datcollate,
	   datctype
FROM pg_database;

-- Crear la base de datos dentro de nuestro tablespace
CREATE DATABASE dba_tienda_online    -- Crear una nueva base de datos
WITH                                 -- Inicie el bloque de opcines    
	OWNER = postgres                 -- Asignamos el usuario propietario de la base de datos
	ENCODING = 'UTF8'                -- la codificación UTF8, lo idal que soporta multiples idiomas
	LC_COLLATE = 'Spanish_Peru.1252' -- Defiiedo el ordenamiento del texto
	LC_CTYPE = 'Spanish_Peru.1252'   -- Clasificar los caracteres si son mayusculas o minusculas
	TABLESPACE = tsp_Tienda_Online   -- Pre definido el tablespace que hemos creado 
	CONNECTION LIMIT = -1            -- Puedo realizar conexiones multiples
	TEMPLATE = template0;            -- utilize com pantilla la base que estoy creando

-- Crear mi esquema
CREATE SCHEMA IF NOT EXISTS Tienda;

CREATE TABLE Tienda.Christian
(
IdCodigo INT,
Nombre varchar(50)
);

-- Asignar por defecto el esquema
SET search_path TO Tienda;

CREATE TABLE ChristianporDefecto
(
IdCodigo INT,
Nombre varchar(50)
);

-- Mover tabla de un esquema a otro
ALTER TABLE public.Christian2 SET SCHEMA tienda;

-- CAMBIAR EL NOMBRE DE MI TABLA
ALTER TABLE public.Christian RENAME TO Christian2;

-- Crear las tablas
-- Crear tablas asignado el tablespace
CREATE TABLE usuarios(
UsuarioId SERIAL PRIMARY KEY,
Nombre VARCHAR(100) NOT NULL,
Email VARCHAR(255) UNIQUE NOT NULL,
FechaRegistro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
)TABLESPACE tsp_Tienda_Online;

-- Insertar registros
INSERT INTO usuarios(nombre,email,fecharegistro)
SELECT 'Usuario_'||gs,
	   'Usuario'||gs||'@skill.com',
	    NOW() -(random() * interval '365 days')
FROM generate_series(2001,4000) gs;

-- Insertar un usuario de forma manual
INSERT INTO usuarios(nombre,email)
VALUES('Genaro Leonel Campos Carmen','genarocampos@gmail.com')

-- VISUALIZAR CAMPOS DE TABLAS
SELECT * FROM Usuarios
ORDER BY UsuarioId DESC;

-- Visualizar las tablas creadas
SELECT tablename
FROM PG_TABLES
WHERE schemaname='public'

SELECT tablename
FROM PG_TABLES
WHERE schemaname='tienda'

-- TABLA PRODUCTO
CREATE TABLE Producto(
ProductoId SERIAL PRIMARY KEY,
Nombre VARCHAR(100) NOT NULL,
Precio DECIMAL
Email VARCHAR(255) UNIQUE NOT NULL,
FechaRegistro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
)TABLESPACE tsp_Tienda_Online;

-- CRAR UNA TABLA QUE TENG LOS MISMOS CMAPOS DENTOR DE POSTGRES
CREATE TABLE EYCOA(
GLAccountNumber VARCHAR(200),
GLAccountName VARCHAR(200),
AccountType VARCHAR(200),
AccountSubType VARCHAR(200),
AccountClass VARCHAR(200),
AccountSubClass VARCHAR(200)
);

COPY EYCOA
FROM 'C:\GestionBaseDatos\PostgreSQL\TableSpace\EY COA 3.csv'
DELIMITER ';'
CSV HEADER;

/*
ERROR:  faltan datos en la columna «glaccountname»
CONTEXT:  COPY eycoa, línea 2: «3XCTA;CUMULATIVE TRANSLATION ADJUSTMENT;EQUITY;EQUITY;OCI;OCI» 

SQL state: 22P04
*/

SELECT * FROM EYCOA;

/*EXPORTA REGITROS*/
COPY EYCOA
TO 'C:\GestionBaseDatos\PostgreSQL\TableSpace\CHRIS.pdf'
DELIMITER ';'
CSV HEADER;

-- archivo de linda tenga duplicados
-- Crear una tabla temporal y la estructura de EYCOA
CREATE TEMP TABLE tmp_EYCOA AS 
SELECT * FROM EYCOA LIMIT 0;

SELECT * FROM tmp_EYCOA;

COPY tmp_EYCOA
FROM 'C:\GestionBaseDatos\PostgreSQL\TableSpace\EY COA 3.csv'
DELIMITER ';'
CSV HEADER;

CREATE TEMP TABLE EYCOA_Data_Limpia AS 
SELECT * FROM EYCOA LIMIT 0;

SELECT * FROM EYCOA_Data_Limpia;

INSERT INTO EYCOA_Data_Limpia
SELECT DISTINCT * 
FROM tmp_EYCOA t
WHERE NOT EXISTS(
	SELECT 1 FROM EYCOA_Data_Limpia g
	WHERE g.GLAccountNumber= t.GLAccountNumber
);

-- Crear una tabla cupones
DROP TABLE IF EXISTS Cupones CASCADE;
CREATE TABLE Cupones(
CuponesId SERIAL PRIMARY KEY,
Codigo VARCHAR(150) UNIQUE NOT NULL,
Descripcion TEXT,
TipoDescuento VARCHAR(30) NOT NULL CHECK(TipoDescuento IN('Porcentaje','MontoFijo')),
ValorDescuento DECIMAL(10,2) NOT NULL CHECK(ValorDescuento > 0),
FechaInicio TIMESTAMP WITH TIME ZONE NOT NULL,
FechaFin TIMESTAMP WITH TIME ZONE NOT NULL,
MaxUsos INTEGER,
UsosActuales INTEGER DEFAULT 0,
MinimoCompra DECIMAL(10,2) DEFAULT 0,
Activo BOOLEAN DEFAULT TRUE,
FechaCreacion TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP--,
--CHECK(FechaFin > FechaInicio)
);

-- INSERTAR REGISTROS
INSERT INTO Cupones(codigo,
	                descripcion,
					tipodescuento,
					valordescuento,
					fechainicio,
					fechafin,
					maxusos,
					minimocompra)
SELECT 'Descuento'||i,
	   'Cupón de descuento especial #'||i,
	   CASE WHEN i % 2=0 THEN 'Porcentaje' ELSE 'MontoFijo' END,
	   CASE WHEN i % 2=0 THEN (random() * 30 + 5)::INTEGER ELSE(random()*200+50)::INTEGER END,
	   NOW()-(random() * INTERVAL '30 days'),
	   NOW()+(random() * INTERVAL '60 days'),
	   (random()* 100 + 10)::INTEGER,
	   CASE WHEN i % 3 = 0 THEN NULL ELSE (random() * 10000 + 500)::INTEGER END
FROM generate_series(1,2000000) AS i;

/*
ERROR:  la sintaxis de entrada no es válida para tipo interval: «2.7428144395713616e-05days» 

SQL state: 22007
*/
--VISUALIZAR TABLA
SELECT * FROM Cupones;




/*
ERROR:  el nuevo registro para la relación «cupones» viola la restricción «check» «cupones_tipodescuento_check»
La fila que falla contiene (1, Descuento1, Cupón de descuento especial #1, Monto Fijo, 136.00, 2025-10-16 20:27:37.960567-05, 2025-10-26 03:19:11.166746-05, 14, 0, 6537.00, t, 2025-10-21 22:14:28.648835-05). 

SQL state: 23514
Detail: La fila que falla contiene (1, Descuento1, Cupón de descuento especial #1, Monto Fijo, 136.00, 2025-10-16 20:27:37.960567-05, 2025-10-26 03:19:11.166746-05, 14, 0, 6537.00, t, 2025-10-21 22:14:28.648835-05).

*/





