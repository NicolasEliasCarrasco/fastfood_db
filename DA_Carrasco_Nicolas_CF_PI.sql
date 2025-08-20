-- Eficiencia de los mensajeros: ¿Cuál es el tiempo promedio desde el despacho hasta la entrega de los pedidos por los mensajeros?

SELECT AVG(DATEDIFF(MINUTE, FechaDespacho, FechaEntrega)) AS PromedioTiempoEntrega
FROM Ordenes WHERE MensajeroID IS NOT NULL;

-- Análisis de Ventas por Origen de Orden: ¿Qué canal de ventas genera más ingresos?

SELECT TOP 1 OO.Descripcion Canal, SUM(O.TotalCompra) AS TotalVenta
FROM Ordenes AS O
INNER JOIN OrigenOrden OO ON (O.OrigenID = OO.OrigenID)
GROUP BY OO.Descripcion ORDER BY TotalVenta DESC;

-- Productividad de los Empleados: ¿Cuál es el volumen de ventas promedio gestionado por empleado?

SELECT E.Nombre AS Empleado, CAST(AVG(O.TotalCompra) AS DECIMAL (10,2)) AS VolumenVentaPromedio
FROM Ordenes AS O
LEFT JOIN Empleados E ON (O.EmpleadoID = E.EmpleadoID)
GROUP BY E.Nombre ORDER BY VolumenVentaPromedio DESC;

-- Análisis de Demanda por Horario y Día: ¿Cómo varía la demanda de productos a lo largo del día?
-- NOTA: Esta consulta no puede ser implementada sin una definición clara del horario (mañana, tarde, noche) en la base de datos existente. 
-- Asumiremos que HorarioVenta refleja esta información correctamente.

SELECT O.HorarioVenta AS Horario, P.Nombre AS Producto, SUM(DO.Cantidad) AS Demanda
FROM Ordenes AS O
INNER JOIN DetalleOrdenes DO ON (O.OrdenID = DO.OrdenID)
INNER JOIN Productos P ON (DO.ProductID = P.ProductID)
GROUP BY O.HorarioVenta, P.Nombre ORDER BY O.HorarioVenta, Demanda DESC;

-- Comparación de Ventas Mensuales: ¿Cómo se comparan las ventas mensuales de este año con el año anterior?

SELECT YEAR(FechaOrdenTomada) AS 'Año', MONTH(FechaOrdenTomada) AS Mes,
	SUM(TotalCompra) AS Venta
FROM Ordenes WHERE YEAR(FechaOrdenTomada) >= 2023 AND YEAR(FechaOrdenTomada) <= 2024
GROUP BY YEAR(FechaOrdenTomada), MONTH(FechaOrdenTomada) ORDER BY Venta DESC;

--Análisis de Fidelidad del Cliente: ¿Qué porcentaje de clientes son recurrentes versus nuevos clientes cada mes? 
-- NOTA: La consulta se enfocaría en la frecuencia de órdenes por cliente para inferir la fidelidad.

SELECT C.Nombre, COUNT(*) NumeroOrdenes
FROM Ordenes AS O
INNER JOIN Clientes C ON (O.ClienteID = C.ClienteID)
GROUP BY C.Nombre ORDER BY NumeroOrdenes DESC;
