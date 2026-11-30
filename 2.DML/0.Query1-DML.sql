-- Formas de INSERTAR Datos
use Turismo_JLLB;
go
--1ra Forma Larga
Select * from jllb.Pais

--no se inserta idpais, porque es identity
INSERT INTO JLLB.Pais (nombrepais, codigoiso, fecha_registro) VALUES ('Perú','PER',GETDATE())

dbcc CHECKIDENT ('JLLB.Pais', reseed, 0)

delete jllb.Pais;
--2da Forma Corta
INSERT INTO JLLB.Pais VALUES ('Argentina','ARG',GETDATE())

Select * from jllb.Pais
--3ra Forma
Select distinct
country as nombrepais
from Northwind.dbo.customers
order by 1 asc

INSERT INTO jllb.Pais
SELECT DISTINCT
    country AS nombrepais,
    CASE country
        WHEN 'Belgium' THEN 'BEL'
        WHEN 'Brazil' THEN 'BRA'
        WHEN 'Argentina' THEN 'ARG'
        WHEN 'France' THEN 'FRA'
        WHEN 'Germany' THEN 'DEU'
        WHEN 'Mexico' THEN 'MEX'
        WHEN 'Spain' THEN 'ESP'
        WHEN 'UK' THEN 'GBR'
        WHEN 'USA' THEN 'USA'
        WHEN 'Venezuela' THEN 'VEN'
        WHEN 'Austria' THEN 'AUT'
        WHEN 'Canada' THEN 'CAN'
        WHEN 'Denmark' THEN 'DNK'
        WHEN 'Finland' THEN 'FIN'
        WHEN 'Ireland' THEN 'IRL'
        WHEN 'Italy' THEN 'ITA'
        WHEN 'Norway' THEN 'NOR'
        WHEN 'Poland' THEN 'POL'
        WHEN 'Portugal' THEN 'PRT'
        WHEN 'Sweden' THEN 'SWE'
        WHEN 'Switzerland' THEN 'CHE'
        ELSE 'N/A'
    END AS CodigoISO,
    GETDATE() AS FECHA_REGISTRO
FROM Northwind.dbo.Customers
where country <> 'Argentina'
ORDER BY nombrepais ASC