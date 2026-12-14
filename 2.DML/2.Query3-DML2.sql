--ACTUALIZAR DATOS

/*
UPDATE TABLA
SET
	CAMPO ='NUEVO VALOR', --UN SOLO VALOR
	CAMPO2 = 'NUEVO VALOR',
	CAMPO3 = 'NUEVO VALOR'
	...
*/

select * from jllb.Direccion
where iddireccion=14

UPDATE JLLB.Direccion --actualiza en la tabla
SET --Columnas
	tipo_calle = 'Av.',
	calle='Atahualpa',
	numero=120,
	referencia='Frente Capac Ñan'
where iddireccion=14

--ELIMINAR DATOS

/*
	DELETE -- No Reinicia identity
	DELETE FROM TABLE --> VACIO LOS REGISTROS DE LA TABLA
*/
delete FROM jllb.Direccion -- Vacia todos los registros	
/*
	DELETE TABLE
	WHERE ID=14 --> ELIMINANDO UN REGISTRO SEGUN CONDICION
*/
delete FROM jllb.Direccion -- Vacia todos los registros
where iddireccion=65
--WHERE ciudad='Cajamarca'

--DELETE CON TOP
/*
	Cantidad determinada de registros
	DELETE TOP(10)
	FROM CLIENTES;
*/

--DELETE UNSANDO JOIN
/*
DELETE FROM TABLE
	INNER JOIN TABLE2
	ON TABLE.ID = TABLE2.ID
*/

-- ELIMINAR USANDO TRUNCATE 
--> No puedes usar WHERE
--> Reinicia identity
-- TRUNCATE TABLE NOMBRETABLA; --

-- USANDO DROP -->Elimina la estructura tabla
--DROP TABLE CLIENTES;
