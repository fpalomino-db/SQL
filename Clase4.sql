#Visualizar las tablas de nuestra base de datos
SHOW TABLES;

#PROCEDIMIENTOS ALMACENADOS
-- Listar los libros
DELIMITER //
CREATE PROCEDURE sp_Listar_Libros()
BEGIN
SELECT * FROM Libros;
END //

-- Utilizar el procedmiento almacenado
CALL sp_Listar_Libros();

-- listado completo
DELIMITER //
CREATE PROCEDURE sp_Listar_Libros_Categoria_Editoriales()
BEGIN
	SELECT L.IdLibro,
		   L.Titulo,
		   L.AnioPublicacion,
		   L.ISBN,
		   C.Nombre AS Categoria,
		   E.Nombre AS Editorial
	FROM Libros L
	JOIN Categoria C ON L.IdCategoria=C.IdCategoria
	JOIN Editoriales E ON L.IdEditorial=E.IdEditorial;
END //

-- Uitlizar SP
CALL sp_Listar_Libros_Categoria_Editoriales();

-- Crear procedimientoa almacenado con paremeto liste
DELIMITER //
CREATE PROCEDURE sp_Listar_Libros_Parametro(IN p_Titulo VARCHAR(100))
BEGIN
	SELECT L.IdLibro,
		   L.Titulo,
		   L.AnioPublicacion,
		   L.ISBN,
		   C.Nombre AS Categoria,
		   E.Nombre AS Editorial
	FROM Libros L
	JOIN Categoria C ON L.IdCategoria=C.IdCategoria
	JOIN Editoriales E ON L.IdEditorial=E.IdEditorial
    WHERE L.Titulo LIKE CONCAT('%',p_Titulo,'%');
END //

-- Uitlizar SP
CALL sp_Listar_Libros_Parametro('x');

-- ELIMINAR PROCEDIMIENTO ALMACENADO
DROP PROCEDURE sp_Listar_Libros_Parametro_T;

-- Listado y mostrar registros completos si con parametro en blanco 
DELIMITER //
CREATE PROCEDURE sp_Listar_Libros_Parametro_T(IN p_Titulo VARCHAR(100))
BEGIN
	SELECT L.IdLibro,
		   L.Titulo,
		   L.AnioPublicacion,
		   L.ISBN,
		   C.Nombre AS Categoria,
		   E.Nombre AS Editorial
	FROM Libros L
	JOIN Categoria C ON L.IdCategoria=C.IdCategoria
	JOIN Editoriales E ON L.IdEditorial=E.IdEditorial
    WHERE L.Titulo IS NULL OR L.Titulo = '' OR L.Titulo LIKE CONCAT('%',p_Titulo,'%');
END //

-- Utilizar SP
CALL sp_Listar_Libros_Parametro_T(NULL);

-- Mostrar los registros si no encuntra lo buscado

-- Procedimiento almacenado para insertar
DELIMITER //
CREATE PROCEDURE SP_Agregar_Registro_Editorial(
IN p_Nombre VARCHAR(100),
IN p_Direccion VARCHAR(100),
IN p_Telefono VARCHAR(25),
IN p_Email VARCHAR(100)
)
BEGIN
	INSERT INTO Editoriales(Nombre,Direccion,Telefono,Email)
    VALUES(p_Nombre,p_Direccion,p_Telefono,p_Email);
END//

-- USAR
CALL SP_Agregar_Registro_Editorial('Editorial Macro','Centro de Lima','9874451','EditorialMacro@gmail.com');

-- Procedimiento almacenado para Actualizar
DELIMITER //
CREATE PROCEDURE sp_Actualizar_Editorial(
IN p_Codigo INT,
IN p_Nombre VARCHAR(100),
IN p_Direccion VARCHAR(100),
IN p_Telefono VARCHAR(25),
IN p_Email VARCHAR(100)
)
BEGIN
	UPDATE Editoriales SET Nombre = p_Nombre,
						   Direccion = p_Direccion,
                           Telefono = p_Telefono,
                           Email = p_Email
                         WHERE IdEditorial = p_Codigo;  
END //

-- Usar PA
CALL sp_Actualizar_Editorial(1,'Omega','Lima sn','4444-002','Omega@hotmail.com');

-- Procedimiento almacenado para Eliminar
DELIMITER //
CREATE PROCEDURE sp_Eliminar_Editorial(
IN p_Codigo INT
)
BEGIN
	DELETE FROM Editoriales 
           WHERE IdEditorial = p_Codigo;  
END //

-- Usar PA
CALL sp_Eliminar_Editorial(2);
/*
0	65	20:22:19	CALL sp_Eliminar_Editorial(1)	Error Code: 1451. Cannot delete or update a parent row: a foreign key constraint fails (`db_biblioteca`.`libros`, CONSTRAINT `libros_ibfk_2` FOREIGN KEY (`IdEditorial`) REFERENCES `editoriales` (`IdEditorial`))	0.016 sec
*/

-- Procedimiento almacenado para Actualizar
DELIMITER //
CREATE PROCEDURE sp_Actualizar_Editorial_A(
IN p_Codigo INT,
IN p_Nombre VARCHAR(100),
IN p_Direccion VARCHAR(100),
IN p_Telefono VARCHAR(25),
IN p_Email VARCHAR(100),
IN p_Estado INT
)
BEGIN
	UPDATE Editoriales 
    SET Nombre = COALESCE(NULLIF(p_Nombre,''),Nombre),
						   Direccion = COALESCE(NULLIF(p_Direccion,''),Direccion),
                           Telefono = COALESCE(NULLIF(p_Telefono,''),Telefono),
                           Email = COALESCE(NULLIF(p_Email,''),Email),
                           Estado = COALESCE(NULLIF(p_Estado,''),Estado)
                         WHERE IdEditorial = p_Codigo;  
END //

/*
20:34:41	CREATE PROCEDURE sp_Actualizar_Editorial_A( IN p_Codigo INT, IN p_Nombre VARCHAR(100), 
IN p_Direccion VARCHAR(100), IN p_Telefono VARCHAR(25), IN p_Email VARCHAR(100), IN p_Estado INT ) 
BEGIN  UPDATE Editoriales SET Nombre = COALESCE(NULLIF(p_Nombre, ''),Nombre),        
  Direccion = COALESCE(NULLIF(p_Direccion,''),Direccion),                            
  Telefono = COALESCE(NULLIF(p_Telefono,''),Telefono),                           
  Email = COALESCE(NULLIF(p_Email''),Email),                           
  Estado = COALESCE(NULLIF(p_Estado''),Estado)                      
  WHERE IdEditorial = p_Codigo;  
  END	Error Code: 1582. Incorrect parameter count in the call to native function 'NULLIF'	0.000 sec
*/

-- Usar PA
CALL sp_Actualizar_Editorial_A(1,'','','','',TRUE);

CALL sp_Actualizar_Editorial_A(1,'','','5555-001','',TRUE);

DROP PROCEDURE sp_Actualizar_Editorial_CRUD;

-- Daniel pedido el CRUD
DELIMITER //
CREATE PROCEDURE sp_Actualizar_Editorial_CRUD(
IN p_Accion VARCHAR(16),
IN p_Codigo INT,
IN p_Nombre VARCHAR(100),
IN p_Direccion VARCHAR(100),
IN p_Telefono VARCHAR(25),
IN p_Email VARCHAR(100),
IN p_Estado INT
)
BEGIN
	IF p_Accion = 'INSERT' THEN
		INSERT INTO Editoriales(Nombre,Direccion,Telefono,Email)
		VALUES(p_Nombre,p_Direccion,p_Telefono,p_Email);
    ELSEIF p_Accion = 'UPDATE' THEN
		UPDATE Editoriales 
		SET Nombre = COALESCE(NULLIF(p_Nombre,''),Nombre),
							   Direccion = COALESCE(NULLIF(p_Direccion,''),Direccion),
							   Telefono = COALESCE(NULLIF(p_Telefono,''),Telefono),
							   Email = COALESCE(NULLIF(p_Email,''),Email),
							   Estado = COALESCE(NULLIF(p_Estado,''),Estado)
							 WHERE IdEditorial = p_Codigo;  
	ELSEIF p_Accion = 'DELETE' THEN
		DELETE FROM Editoriales 
			  WHERE IdEditorial = p_Codigo;
    ELSEIF p_Accion = 'LIST' THEN
		SELECT * FROM Editoriales;
    ELSEIF p_Accion = 'LISTBYTITLE' THEN
		SELECT * FROM Editoriales 
        WHERE Nombre LIKE CONCAT('%',p_Nombre,'%');
    END IF;    
END //

-- Utilizarlo
CALL sp_Actualizar_Editorial_CRUD('LIST',NULL,NULL,NULL,NULL,NULL,NULL);
CALL sp_Actualizar_Editorial_CRUD('LISTBYTITLE',NULL,'Omega',NULL,NULL,NULL,NULL);
CALL sp_Actualizar_Editorial_CRUD('INSERT',NULL,'LEONEL','CHORRILLOS','968774161','Leonel@gmail.com',TRUE);
CALL sp_Actualizar_Editorial_CRUD('UPDATE',1,'','Ica','','',TRUE);
CALL sp_Actualizar_Editorial_CRUD('DELETE',4,NULL,NULL,NULL,NULL,TRUE);
/*
21:13:38	CALL sp_Actualizar_Editorial_CRUD('LISTBYTITLE',NULL,'Omega',NULL,NULL,NULL,NULL)	Error Code: 1406. Data too long for column 'p_Accion' at row 1	0.000 sec

CALL sp_Actualizar_Editorial_CRUD('LISTBYTITLE',NULL,'Omega',NULL,NULL,NULL,NULL)

*/

# VISTA
CREATE VIEW v_LibrosDetalle AS
SELECT L.IdLibro,
		   L.Titulo,
		   L.AnioPublicacion,
		   L.ISBN,
		   C.Nombre AS Categoria,
		   E.Nombre AS Editorial
	FROM Libros L
	JOIN Categoria C ON L.IdCategoria=C.IdCategoria
	JOIN Editoriales E ON L.IdEditorial=E.IdEditorial

-- UTILIZAR
SELECT * FROM v_LibrosDetalle;

#TRIGGER
CREATE TABLE IF NOT EXISTS Auditoria(
IdAuditoria INT AUTO_INCREMENT PRIMARY KEY,
TablaAfectada VARCHAR(150),
IdRegistro INT,
Usuario VARCHAR(200),
Accion VARCHAR(30),
FechaCreacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- TRIGGER PARA AUDITAR INSERCION DE LA TABLA EDITORIALES
DELIMITER //
CREATE TRIGGER tr_Auditoria_AgregarRegistro_Editorial
AFTER INSERT ON Editoriales
FOR EACH ROW
BEGIN
	INSERT INTO Auditoria(TablaAfectada,IdRegistro,Usuario,Accion)
    VALUES('Editoriales',NEW.IdEditorial,USER(),'INSERT');
END //

#sacar backup
mysqldump -u root -p --databases db_biblioteca > "C:\GestionBaseDatos\MySQL\Clases_13al16\db_Bilioteca_Full_16102025_2153_d.sql"

#Restarura backup
mysqldump -u root -p --databases db_biblioteca < "C:\GestionBaseDatos\MySQL\Clases_13al16\db_Bilioteca_Full_16102025_2153_d.sql"

#Usuarios
CREATE USER IF NOT EXISTS 'usuarioConsulta'@'localhost' IDENTIFIED BY '123456';

-- Asiganr permisos
GRANT SELECT ON db_biblioteca.Libros TO 'usuarioConsulta'@'localhost';
GRANT INSERT ON db_biblioteca.Libros TO 'usuarioConsulta'@'localhost';
GRANT UPDATE,DELETE ON db_biblioteca.Libros TO 'usuarioConsulta'@'localhost';

SELECT * FROM Libros;
SELECT * FROM Autores;
SELECT * FROM Editoriales;
SELECT * FROM Categoria;
SELECT * FROM Auditoria;