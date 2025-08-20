USE [FastFood_DB];

--Pregunta 1 : ¿Cómo puedo obtener una lista de todos los productos junto con sus categorías?

SELECT A.Nombre AS NombreProducto, B.Nombre AS NombreCategoria FROM [dbo].[Productos] AS A
INNER JOIN [dbo].[Categorias] AS B
ON A.CategoriaID = B.CategoriaID

-- Pregunta 2: ¿Cómo puedo saber a qué sucursal está asignado cada empleado?

SELECT
A.Nombre AS NombreEmpleado,
A.Posicion,
A.Departamento,
A.Rol,
B.Nombre AS NombreSucursal,
B.Direccion
FROM [dbo].[Empleados] AS A
INNER JOIN [dbo].[Sucursales] AS B
ON A.SucursalID = B.SucursalID

-- Pregunta 3: ¿Existen productos que no tienen una categoría asignada?

SELECT
A.nombre AS NombreProducto,
b.Nombre AS NombreCategoria
FROM [dbo].[Productos] AS A
LEFT JOIN [dbo].[Categorias] AS B
ON A.CategoriaID = B.CategoriaID
WHERE B.CategoriaID IS NULL;
--no hay producto que no tenga una categoria

-- Pregunta 4: ¿Cómo puedo obtener un detalle completo de las órdenes, 
-- incluyendo el Nombre del cliente, Nombre del empleado que tomó la orden, y Nombre del mensajero que la entregó?

SELECT
A.OrdenID,
A.TotalCompra,
A.FechaOrdenTomada,
B.Nombre AS NombreCliente,
C.Nombre AS NombreEmpleado,
D.Nombre AS NombreMensajero
FROM [dbo].[Ordenes] AS A
INNER JOIN [dbo].[Clientes] AS B
ON A.ClienteID = B.ClienteID
INNER JOIN [dbo].[Empleados] AS C
ON A.EmpleadoID = C.EmpleadoID
INNER JOIN [dbo].[Mensajeros] AS D
ON A.MensajeroID=D.MensajeroID

-- Pregunta 5: ¿Cuántos artículos correspondientes a cada 
-- categoría de Productos se han vendido en cada sucursal?
-- Mostrar aquellas categorias con 10 o mas articulos vendidos

SELECT
C.Nombre AS NombreCategoria,
SUM(Cantidad) AS Cantidad
FROM [dbo].[DetalleOrdenes] AS A
INNER JOIN [dbo].[Productos] AS B
ON A.ProductID = B.ProductID
INNER JOIN [dbo].[Categorias] AS C
ON B.CategoriaID = C.CategoriaID
INNER JOIN [dbo].[Ordenes] AS D
ON A.OrdenID = D.OrdenID
WHERE Cantidad >= 10
GROUP BY C.Nombre
HAVING SUM(Cantidad) > = 10
