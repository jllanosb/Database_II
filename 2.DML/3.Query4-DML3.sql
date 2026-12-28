USE BancoAlimentos_JLLB
-- =====================================================================
-- CONSULTAS BÁSICAS CON SELECT, FROM, WHERE, ORDER BY Y TOP
-- =====================================================================

-- Consulta 1: Mostrar los 10 alimentos con mayor cantidad disponible
SELECT TOP 10
	Nombre,
	Cantidad,
	UnidadMedida,
	FechaVencimiento
FROM JLLB.Alimento
ORDER BY Cantidad DESC;

-- Consulta 2: Listar las 5 empresas donantes activas ordenadas alfabéticamente
SELECT TOP 5
	RazonSocial,
	RUC,
	Telefono,
	Correo
FROM JLLB.EmpresaDonantes
WHERE Estado = 1 --1 ACTIVO, 0 INACTIVO
ORDER BY 1 ASC;

-- Consulta 3: Mostrar los 3 alimentos más próximos a vencer (fecha de vencimiento más cercana)
select top 3
	Nombre,
	FechaIngreso,
	FechaVencimiento,
	--DATEDIFF --> Calcular la diferencia entre dos fechas
	DATEDIFF(day, GETDATE(), FechaVencimiento) as DiasRestantes,
	DATEDIFF(week, GETDATE(), FechaVencimiento) as semanasRestantes
from jllb.Alimento
where FechaVencimiento > GETDATE()
order by FechaVencimiento asc;

select top 3
	Nombre,
	FechaIngreso,
	FechaVencimiento,
	--DATEDIFF --> Calcular la diferencia entre dos fechas
	DATEDIFF(DAY, GETDATE(), FechaVencimiento) as DiasRestantes
from jllb.Alimento
group by Nombre, FechaIngreso,FechaVencimiento
having DATEDIFF(DAY, GETDATE(), FechaVencimiento) >= 0
order by FechaVencimiento asc;

-- Consulta 4: Listar las primeras 5 organizaciones del distrito de 'La Victoria'
SELECT TOP 5
	nombre,
	Distrito,
	Responsable,
	Telefono
FROM JLLB.Organizacion
WHERE Distrito='Comas'

-- Consulta 5: Mostrar los 8 alimentos de la categoría 'Granos y Cereales' con mayor cantidad

Select TOP 8
	a.Nombre,
	a.Cantidad,
	a.UnidadMedida,
	c.NombreCategoria
FROM JLLB.Alimento A
INNER JOIN JLLB.CategoriaAlimento C
ON A.IdCategoria = C.IdCategoria
WHERE C.NombreCategoria = 'Lácteos' 
order by a.Cantidad desc;

-- Consulta 6: Listar las 5 empresas donantes inactivas (Estado = 0)

-- Consulta 7: Mostrar los 10 alimentos ingresados más recientemente (últimos 10 ingresos)

-- Consulta 8: Listar las primeras 3 organizaciones con responsable que contenga 'María'
SELECT TOP 3
*
FROM JLLB.Organizacion
--WHERE Responsable LIKE 'P%'
--WHERE Responsable LIKE '%a'
--WHERE Responsable LIKE 'J_a'
--WHERE Responsable not LIKE '[ACL]%' --WHERE Responsable  LIKE '[^ACL]%'
WHERE Responsable LIKE '%os%'
--where responsable like 'L%' and distrito like '%s'

/*
'P%' --Todos los que inician con P seguido de cualquier caracter
'%a' --Todos los que terminan en A de cualquier caracter anterior
'%Os%' --Todos lo que contenga os en cualquier parte del texto
'J_ana' __Logintu con un caracter o pisiicon especifica
'[ACL]%' -- que empiece con la letra A, C o L
*/

-- Consulta 9: Mostrar los 5 alimentos con fecha de vencimiento en el año 2027

WHERE YEAR (FechaVencimiento) = 2027
-- Consulta 10: Listar las 5 organizaciones de los distritos de 'San Juan de Lurigancho' o 'Comas'

-- =====================================================================
-- CONSULTAS CON FUNCIONES INTEGRADAS, JOINS, GROUP BY Y HAVING
-- =====================================================================

-- Consulta 1: Contar el número total de entregas realizadas por cada organización

-- Consulta 2: Mostrar las organizaciones que han recibido más de 3 entregas
SELECT
	O.Nombre AS ORGANIZACION,
	o.Distrito,
	COUNT(E.IdEntrega) AS TotalEntregas
FROM JLLB.Organizacion O
INNER JOIN JLLB.Entregas E
ON O.IdOrganizacion = E.IdOrganizacion
group by o.Nombre, o.Distrito
having count(e.IdEntrega) >2;

-- Consulta 3: Calcular la cantidad promedio entregada por cada empresa donante

-- Consulta 4: Mostrar las empresas que han donado más de 300 unidades en total

-- Consulta 5: Contar cuántos alimentos de cada categoría han sido donados

-- Consulta 6: Mostrar las categorías con más de 3 alimentos registrados

-- Consulta 7: Encontrar la fecha de la entrega más reciente y la más antigua por organización


-- Consulta 8: Mostrar las organizaciones que han recibido alimentos de más de 5 categorías diferentes

-- Consulta 9: Calcular estadísticas de entregas por distrito

-- Consulta 10: Mostrar las empresas que han donado alimentos con fecha de vencimiento menor a 6 meses
SELECT
	ED.RazonSocial AS Empresa,
	ed.RUC,
	count(a.IdAlimento) as AlimentosProximoVencer,
	min (a.FechaVencimiento) as FechaVencMasCercana,
	sum (a.Cantidad) as CantidadenRiesgo
FROM JLLB.EmpresaDonantes ED
INNER JOIN JLLB.Alimento A
on ed.IdEmpresa = a.IdEmpresa
--DATEADD sumar o restar cantidad determinadas de tiempo
WHERE a.FechaVencimiento <= DATEADD(MONTH,6, GETDATE())
and FechaVencimiento > getdate()
group by ED.RazonSocial,	ed.RUC
having count(a.IdAlimento) > 0
order by CantidadenRiesgo desc;
