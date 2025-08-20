USE [FastFood_DB];

--1 Pregunta: Total de ventas globales

SELECT SUM(TotalCompra) AS Total_Ventas FROM [dbo].[Ordenes];

--CAST nos permite convertir una columna de un tipo de dato a otro
--WHERE -> GROUP BY -> HAVING -> ORDER BY (este solo acepta alias)
--2 Pregunta: 

SELECT CategoriaID, CAST(AVG(Precio) as decimal(10, 2)) AS promedio_precio 
FROM [dbo].[Productos] GROUP BY CategoriaID ORDER BY promedio_precio DESC;

--3 Pregunta:

SELECT SucursalID AS sucursal, MIN(TotalCompra) as min_orden, MAX(TotalCompra) as max_orden
FROM [dbo].[Ordenes] group by SucursalID;

--4 Pregunta: Mayor numero de kilometros recorridos para entregar

Select MAX(kilometrosRecorrer) AS numero_maximo_km FROM [dbo].[Ordenes];
SELECT TOP 1 OrdenID,KilometrosRecorrer From [dbo].[Ordenes] ORDER BY KilometrosRecorrer DESC;

--5 pregunta: Cual es la cantidad promedio de productos por orden?

SELECT * FROM [dbo].[DetalleOrdenes]

SELECT  SUM(Cantidad)/count(DISTINCT ordenID)
FROM [dbo].[DetalleOrdenes]

SELECT SUM(Cantidad) as cantidad FROM [dbo].[DetalleOrdenes] GROUP BY OrdenID;

SELECT OrdenID, AVG(Cantidad) AS promedio_cantidad FROM [dbo].[DetalleOrdenes] GROUP BY OrdenID;

--6 Pregunta: Total de ventas por tipo de pago

SELECT B.Descripcion AS tipo_pago, SUM(TotalCompra) AS total_venta FROM [dbo].[Ordenes] AS a, [dbo].[TiposPago] AS b
WHERE a.[TipoPagoID] = B.[TipoPagoID] GROUP BY b.Descripcion ORDER BY total_venta DESC;

--7 Pregunta: Sucursal con la venta promedio mas alta

SELECT TOP 1 SucursalID, AVG(TotalCompra) venta_promedio FROM [dbo].[Ordenes] GROUP BY SucursalID ORDER BY venta_promedio DESC;

--8 Pregunta: cuales son las sucursales que han generado ventas totales por encima de los 1000 usd?

SELECT SucursalID, SUM(TotalCompra) AS venta_promedio 
FROM [dbo].[Ordenes] GROUP BY SucursalID HAVING SUM(TotalCompra) > 1000;

--9 Pregunta: Como se compraran las ventas promedio antes y despues del 1 de julio de 2023?

SELECT AVG(TotalCompra) AS venta_promedio_luego_del_1_Julio
From [dbo].[Ordenes] WHERE FechaOrdenTomada > '2023-07-01'

SELECT AVG(TotalCompra) AS venta_promedio_luego_del_1_Julio
From [dbo].[Ordenes] WHERE FechaOrdenTomada < '2023-07-01'

--Otra forma mas complicada de la pregunta 9:

SELECT CASE WHEN FechaOrdenTomada >= '2023-07-01' THEN 'despues de julio'
WHEN FechaOrdenTomada < '2023-07-01' THEN 'Antes_de_julio' END periodo, 
AVG(TotalCompra) as venta_promedio
FROM [dbo].[Ordenes] GROUP BY CASE WHEN FechaOrdenTomada >= '2023-07-01' THEN 'despues de julio'
WHEN FechaOrdenTomada < '2023-07-01' THEN 'Antes_de_julio' END;

--pregunta 10: Durante que horario del dia (mañana, tarde, noche) se registra la mayor cantidad
--de ventas, cual es el ingreso promedio de estas ventas, y cual ah sido el importe maximo alcanzado por un orden en dicha jornada?

SELECT HorarioVenta, COUNT(OrdenID) AS venta_total, AVG(TotalCompra) AS venta_promedio 
FROM [dbo].[Ordenes] GROUP BY HorarioVenta;

