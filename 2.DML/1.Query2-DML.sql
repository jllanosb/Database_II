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

-- Cargar Datos Tabla Region (Departamentos)
select * from jllb.Region
Select * from TURISMOPERU_JLLB.jllb.region
INSERT INTO jllb.Region
Select
	nombreregion as nomregion,
	codigo_ubigeo as codigoubigeo,
	id_pais as idpais,
	GETDATE() as fecha_registro
from TURISMOPERU_JLLB.jllb.region

-- Cargar Datos Tabla Subregion (Provincias)
select * from jllb.Subregion
Select * from TURISMOPERU_JLLB.jllb.subregion
INSERT INTO jllb.subRegion
Select
	nombresubregion as nomregion,
	codigo_ubigeo as codigo_ubigeo,
	id_region as idregion,
	GETDATE() as fecha_registro
from TURISMOPERU_JLLB.jllb.subregion

-- Cargar Datos Tabla Ciudad (distritos)
select * from jllb.ciudad
Select * from TURISMOPERU_JLLB.jllb.ciudad
INSERT INTO jllb.ciudad
Select
	nombreciudad as nomciudad,
	codigo_ubigeo as codigo_ubigeo,
	id_subregion as idsubregion,
	GETDATE() as fecha_registro
from TURISMOPERU_JLLB.jllb.ciudad

-- Cargar Datos Tabla Direccion (distritos)
DELETE jllb.Direccion
dbcc CHECKIDENT ('JLLB.Direccion', reseed, 0)
ALTER TABLE jllb.direccion
ALTER COLUMN altitud DECIMAL(10,2) NULL;

ALTER TABLE jllb.direccion
ALTER COLUMN longitud DECIMAL(11,8) NULL;

select * from jllb.Direccion
Select * from TURISMOPERU_JLLB.jllb.direccion

INSERT INTO jllb.direccion
SELECT
    id_ciudad,
    -- Extraer tipo de vía
    LEFT(calle, CHARINDEX(' ', calle) - 1) AS tipo_calle,
    -- Extraer nombre de la calle
    LTRIM(
        SUBSTRING(
		calle,
		CHARINDEX(' ', calle) + 1,
        LEN(calle)
    )) AS calle,
    numero,
    referencia,
    codigo_postal,
    latitud,
    longitud,
    altitud,
    GETDATE() as fecha_registro
FROM TURISMOPERU_JLLB.jllb.DIRECCION
where id_direccion != 66;