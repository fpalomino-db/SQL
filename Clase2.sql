#CREAR BASE DE DATOS
CREATE DATABASE IF NOT EXISTS DB_Biblioteca
CHARACTER SET utf8mb4
COLLATE utf8mb4_general_ci;

/*
CHARACTER SET utf8mb4 --> Un conjunto de caracteres completos(Simbolos unicode)
COLLATE utf8_general_ci --> Define la forma de comparar los caracteres(insensible mayusculas y minusculas)
COLLATE utf8_unicode_ci --> Ordenamiento más preciso para los idiomas
*/

#VERIFICAR LA CONFIGURACION 
SHOW CREATE DATABASE DB_biblioteca;

#USAR LA BASE DE DATOS DONDE SE VA CREAR LAS TABLAS
USE Db_Biblioteca;

#ELIMINAR TABLA USUARIO DE LA BASE DE DATOS sakila DONDE NO DEBIAMOS CREARLA
DROP TABLE sakila.usuario;
#CREAR TABLA CON SOPORTE UTF-8
/*
Si la base de datos tiene configurado este tipo de soporte
*/
CREATE TABLE Usuario(
IdUsuario int AUTO_INCREMENT primary key,
Nombre VARCHAR(100),
Correo VARCHAR(180)
) CHARACTER SET utf8mb4
COLLATE utf8mb4_general_ci;

#VERIFICAR DE FORMA GLOBAL LA CONFIGURACION
SHOW variables LIKE "CHARACTER_SET%";
SHOW variables LIKE "COLLATION%";

#VISUALIZAR TABLAS (SELECT)
-- MALA PRACTICA
SELECT * FROM USUARIO;

-- Buena practica 
Select IdUsuario,
        Nombre,
        Correo
From Usuario;

#VISUALIZAR TABLAS DE OTRA BASE DE DATOS QUE NO ESTA ACTIVA
SELECT * FROM sakila.actor;

#VER LA ESTRUCTURA DE TU TABLA 
DESCRIBE Autores;

#VER TODAS LAS TABLAS QUE EXISTEN
SHOW TABLES;

#CREAR TABLA QUE SOPORTE TILDES
CREATE TABLE IF NOT EXISTS Autores(
IdAutor int not null auto_increment,
NombreAutor VARCHAR(100) UNIQUE NOT null,
Nacionalidad VARCHAR(50) DEFAULT NULL,
PRIMARY KEY (IdAutor)
)ENGINE=InnoDB auto_increment=1
DEFAULT CHARACTER SET utf8mb4
COLLATE utf8mb4_general_ci;

#INSERTAR REGISTROS
INSERT INTO Autores(NombreAutor,País)
VALUES("Mario Vargas Llosa", "Peruana"),
	  ("Isabel Allende", "Chilena"),
      ("Jorge Luis Borges", "Argentina"),
      ("Stephen King", "EstadoUnidense"),
      ("Laura Esquivel", NULL);
      
#RESTABLEECE EL ID
TRUNCATE TABLE Categoria;

#MODIFICAR EL TAMAÑO DEL CAMPOS
ALTER TABLE Autores
modify column Nacionalidad VARCHAR(100);

#CAMBIAR EL NOMBRE DEL CAMPO
ALTER TABLE Autores
CHANGE column Nacionalidad País VARCHAR(200);

#LISTAR LA TABLA AUTORES 
SELECT * FROM Autores;

#ACTUALIZAR REGISTROS
UPDATE Autores SET País= "Colombiana" 
where idAutor=5;

#ACTIVAR SEGURIDAD DE ACTUALIZACION DE FORMA MASIVA
SET SQL_SAFE_UPDATES =0;

#Insertar registros de forma aleatoria
INSERT INTO Autores(NombreAutor,País)
SELECT CONCAT("Autor_",FLOOR(RAND()*1000000)) AS NombreAutor,
	   ELT(FLOOR(1 + (RAND() * 10)),
       "Perú",
       "Mexico",
       "Argentina",
       "Colombia",
       "Chile",
       "España",
       "Ecuador",
       "Venezuela",
       "Ecuador",
       "Uruguay",
       "Bolivia"
       )as País
FROM(SELECT 1 FROM information_schema.columns LIMIT 2000) AS temp;

#PAGINACION A MIS RESULTADOS
SELECT * FROM Autores
LIMIT 1000 OFFSET 3001; #--> CONSULTA DESDE 3000 HACIA ARRIBA CON UN LIMITE DE 1000 VALORES A MOSTRAR

#LIMITE DE MIS RESULTADOS
SELECT * FROM Autores
-- LIMIT 5000 
ORDER by IdAutor DESC;

#ELIMINAR TODOS LOS REGISTROS
DELETE FROM Autores;

#ELIMINAR SOLO UN REGISTRO 
DELETE FROM Autores 
WHERE IdAutor= 1999;

#ELIMINAR VARIOS REGISTROS
DELETE FROM Autores
WHere IdAutor in(1999,1995,1996,1997);

#TABLA EDITORIALES
CREATE TABLE IF NOT EXISTS Editoriales(
IdEditorial int auto_increment primary key,
Nombre VARCHAR(100) NOT NULL UNIQUE,
Direccion VARCHAR(300),
Telefono VARCHAR(20),
Email VARCHAR(50),
FechaCreacion TIMESTAMP DEFAULT current_timestamp,
Estado BOOLEAN DEFAULT TRUE
);

#INSERTAR REGISTROS
INSERT INTO Editoriales(Nombre, Direccion, Telefono, Email)
VALUES("Tarazona", "Av, Villa del Mar", "920647704", "contact01tarazona@gmail.com");

#VER TABLA
SELECT * FROM Categoria
Where Estado=1;

DELETE FROM Categoria
where Estado = True;  

#ELIMINAR REGISTROS DE FORMA LOGICA
UPDATE Categoria SET Estado=False;

#TABLA CATEGORIAS
CREATE TABLE IF NOT EXISTS Categoria(
idCategoria int auto_increment primary key,
Nombre varchar(50) not null,
Descripcion TEXT,
FechaCreacion TIMESTAMP DEFAULT current_timestamp,
Estado BOOLEAN DEFAULT TRUE
);

SELECT * FROM Categoria
Where Estado=TRUE;

#INSERTAR CATEGORIAS
INSERT INTO Categoria(Nombre,Descripcion)
VALUES('Ficción','Libros y cuentos de ficción'),
	  ('No Ficción','Libros de hechos reales'),
      ('Ciencia','Libros cientificos'),
      ('Historia','Libros de historia'),
      ('Biografía','Biografías de personajes'),
      ('Poesía','colecciones de Poesía'),
      ('Filosofía','Libro de filosofía'),
      ('Arte','Libro sobre arte'),
      ('Cocina','Libro derecetas'),
      ('Autoayuda','Libro de MySQL');

DROP TABLE Categoria;