/*
	LENGUAJE DE MANIPULACION DE DATOS (DML)
*/
USE Turismo_JLLB;
GO
--INSERTAR DATOS MEDIANTE CONSULTA

--Insertar Datos Tabla JLLB.PAIS
Select * from jllb.pais
select * from TURISMO_JLLB.JLLB.pais
INSERT INTO JLLB.PAIS 
Select
	nombrepais,
	codigo_iso as codigoiso,
	GETDATE() as fecha_registro
from TURISMOPERU_JLLB.JLLB.pais
--FROM TURISMO_JLLB.JLLB.pais

-- Cargar Datos Tabla Nacionalidad
Select * from jllb.Nacionalidad
select * from TURISMOPERU_JLLB.jllb.nacionalidad

INSERT INTO JLLB.Nacionalidad
select
	nombrenacionalidad as nomnacionalidad,
	id_pais as idpais,
	GETDATE() AS Fecha_registro
from TURISMOPERU_JLLB.jllb.nacionalidad