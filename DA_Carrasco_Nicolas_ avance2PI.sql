--A modo de ejemplo voy a ir haciendo algunas modificaciones para tener ejemplos de los comnados de SQL

INSERT INTO Mensajeros (Nombre, EsExterno) VALUES
('Mensajero Uno', 0),
('Mensajero Dos', 1),
('Mensajero Tres', 0),
('Mensajero Cuatro', 1),
('Mensajero Cinco', 0),
('Mensajero Seis', 1),
('Mensajero Siete', 0),
('Mensajero Ocho', 1),
('Mensajero Nueve', 0),
('Mensajero Diez', 1)
;

-- A continuacion voy a agregar un elemnto mas a la tabla
--ALTER TABLE [dbo].[Ordenes]
--ADD KilometrosRecorrer DECIMAL(10,2)

Select * from Mensajeros

--A continuacion voy a actualizar una nueva columna a mensajeros
--Primero creo la columna es_externo y luego copio los mismos datos que hay en EsExterno a la primera para que no quede nulo
--Por ultimo utilizo select para ver la tabla por pantalla
ALTER Table Ordenes
ADD FechaOrdenTomada DATETIME
UPDATE Mensajeros
SET es_externo = EsExterno

Select * from Mensajeros

--Ahora voy a borrar esa columna
ALTER TABLE Categorias
DROP COLUMN Nombre

--Aqui comienzo con los ejercicios de la lecture 4

INSERT INTO Categorias(Nombre)
Values
	('Comida Rapida'),
	('Postres'),
	('Bebidas'),
	('Ensaladas'),
	('Desayunos'),
	('Cafeteria'),
	('Helados'),
	('Comida Vegana'),
	('Carnes'),
	('Pizzas');

SELECT * FROM Categorias
;

INSERT INTO Productos (Nombre, CategoriaID, Precio, STOCK)
Values
	('Hamburguesa Deluxe', 1, 9.99, 2),
	('Cheeseburger', 1, 7.99, 1),
	('Pizza Margarita', 10, 11.99, 2),
	('Pizza Pepperoni', 10, 12.99, 1),
	('Helado de Chocolate', 7, 2.99, 3),
	('Helado de Vainilla', 7, 2.99, 3),
	('Ensalada Cesar', 4, 5.99, 1),
	('Ensalada Griega', 4, 6.99, 1),
	('Pastel de Zanahoria', 2, 3.99, 2),
	('Brownie', 2, 2.99, 3);

Select * FROM Productos
;

INSERT INTO Sucursales(Nombre, Direccion)
VALUES
	('Sucursal Central','1234 Main St'),
	('Sucursal Norte','5678 North St'),
	('Sucursal Este','9101 East St'),
	('Sucursal Oeste','1121 West St'),
	('Sucursal Sur','3141 South St'),
	('Sucursal Playa','1516 Beach St'),
	('Sucursal Montaña','1718 Mountain St'),
	('Sucursal Valle','1920 Valley St'),
	('Sucursal Lago','2122 Lake St'),
	('Sucursal Bosque','2324 Forest St');

Select * FROM Sucursales
;

INSERT INTO Empleados (Nombre, Posicion, Departamento, SucursalID, Rol)
VALUES
	('Jhon Doe', 'Gerente', 'Administracion', 1, 'Vendedor'),
	('Jane Smith', 'Subgerente', 'Ventas', 1, 'Vendedor'),
	('Bill Jones', 'Cajero', 'Ventas', 1, 'Vendedor'),
	('Alice Johnson', 'Cocinero', 'Cocina', 1, 'Vendedor'),
	('Tom Brown', 'Barista', 'Cafeteria', 1, 'Vendedor'),
	('Emma Davis', 'Repartidor', 'Logistica', 1, 'Vendedor'),
	('Lucas Miller', 'Atencion al cliente', 'Servicio', 1, 'Vendedor'),
	('Olivia Garcia', 'Encargado de Turno', 'Administracion', 1, 'Vendedor'),
	('Ethan Martinez', 'Mesero', 'Restaurante', 1, 'Vendedor'),
	('Sophia Rodriguez', 'Auxiliar de Limpieza', 'Mantenimiento', 1, 'Vendedor');

Select * FROM Empleados
;

INSERT INTO Clientes (Nombre, Direccion)
VALUES
	('Cliente uno', '1000 A Street'),
	('Cliente dos', '1001 A Street'),
	('Cliente tres', '1002 A Street'),
	('Cliente cuatro', '1003 A Street'),
	('Cliente cinco', '1004 A Street'),
	('Cliente seis', '1005 A Street'),
	('Cliente siete', '1006 A Street'),
	('Cliente ocho', '1007 A Street'),
	('Cliente nueve', '1008 A Street'),
	('Cliente diez', '1009 A Street');

Select * FROM Clientes
;

INSERT INTO OrigenOrden (Descripcion)
Values
	('En linea'),
	('Presencial'),
	('Telefono'),
	('Drive Thru'),
	('App Movil'),
	('Redes Sociales'),
	('Correo Electronico'),
	('Publicidad'),
	('Recomendacion'),
	('Evento');

Select * From OrigenOrden
;

INSERT INTO TiposPago (Descripcion)
VALUES
	('Efectivo'),
	('Tarjeta de Credito'),
	('Tarjeta de Debito'),
	('PayPal'),
	('Transferencia Bancaria'),
	('Criptomonedas'),
	('Cheque'),
	('Vale de Comida'),
	('Cupon de descuento'),
	('Pago Movil');

Select * From TiposPago


INSERT INTO Mensajeros (Nombre, EsExterno) 
VALUES
	('Mensajero Uno', 0),
	('Mensajero Dos', 1),
	('Mensajero Tres', 0),
	('Mensajero Cuatro', 1),
	('Mensajero Cinco', 0),
	('Mensajero Seis', 1),
	('Mensajero Siete', 0),
	('Mensajero Ocho', 1),
	('Mensajero Nueve', 0),
	('Mensajero Diez', 1);

Select * From Mensajeros
;

INSERT INTO Ordenes (ClienteID, EmpleadoID, SucursalID, MensajeroID, TipoPagoID, OrigenID, HorarioVenta, TotalCompra, KilometrosRecorrer, FechaDespacho, FechaEntrega,
FechaOrdenTomada, FechaOrdenLista)
VALUES
	(1,1,1,1,1,1,'Mañana', 1053.51, 5.5, '2023-01-10 08:30:00', '2023-01-10 09:00:00', '2023-01-10 08:00:00', '2023-01-10 08:15:00'),
	(2,2,2,2,2,2,'Tarde', 1075.00, 10.0, '2023-02-15 14:30:00', '2023-02-15 15:00:00', '2023-02-15 13:30:00', '2023-02-15 14:00:00'),
	(3,3,3,3,3,3,'Noche', 920.00, 2.0, '2023-03-20 19:30:00', '2023-03-20 20:00:00', '2023-03-20 19:00:00', '2023-03-20 19:15:00'),
	(4,4,4,4,4,4,'Mañana', 930.00, 0.5, '2023-04-25 09:30:00', '2023-04-25 10:00:00', '2023-04-25 09:00:00', '2023-04-25 09:15:00'),
	(5,5,5,5,5,5,'Tarde', 955.00, 8.0, '2023-05-30 15:30:00', '2023-05-30 16:00:00', '2023-05-30 15:00:00', '2023-05-30 15:15:00'),
	(6,6,6,6,6,1,'Noche', 945.00, 12.5, '2023-06-05 20:30:00', '2023-06-05 21:00:00', '2023-06-05 20:00:00', '2023-06-05 20:15:00'),
	(7,7,7,7,7,2,'Mañana', 1065.00, 7.5, '2023-07-10 08:30:00', '2023-07-10 09:00:00', '2023-07-10 08:00:00', '2023-07-10 08:15:00'),
	(8,8,8,8,8,3,'Tarde', 1085.00, 9.5, '2023-08-15 14:30:00', '2023-08-15 15:00:00', '2023-08-15 14:00:00', '2023-08-15 14:15:00'),
	(9,9,9,9,9,4,'Noche', 1095.00, 3.0, '2023-09-20 19:30:00', '2023-09-20 20:00:00', '2023-09-20 19:00:00', '2023-09-20 19:15:00'),
	(10,10,10,10,10,5,'Mañana', 900.00, 15.0, '2023-10-25 09:30:00', '2023-10-25 10:00:00', '2023-10-25 09:00:00', '2023-10-25 09:15:00');

SELECT * FROM Ordenes
;

INSERT INTO DetalleOrdenes (OrdenID, ProductID, Cantidad, Precio)
VALUES
	(1, 1, 3, 23.44),
	(1, 2, 5, 45.14),
	(1, 3, 4, 46.37),
	(1, 4, 4, 42.34),
	(1, 5, 1, 18.25),
	(1, 6, 4, 20.08),
	(1, 7, 2, 13.31),
	(1, 8, 2, 20.96),
	(1, 9, 4, 30.13),
	(1, 10, 3, 38.34);

SELECT * FROM DetalleOrdenes
;

--Preguntas para consultas
--Registro unicos en las tablas ordenes

Select Distinct OrdenID From [dbo].[Ordenes];

Select COUNT(OrdenID) AS RegistrosUnicosOrdenes From [dbo].[Ordenes];--Contamos los registros y a su vez le damos un alias

--Empleados por departamento
SELECT Departamento, COUNT(EmpleadoID) AS Empleados From [dbo].[Empleados]
Group BY Departamento;

--Productos por categoria
Select CategoriaID AS CATEGORIA, COUNT(ProductID) As Productos From [dbo].[Productos] GROUP BY CategoriaID;

--Clientes importados a tabla clientes (Utilizaremos JOIN)
SELECT COUNT(ClienteID) AS Clientes FROM [dbo].[Clientes];

--Analisis de desempeño de sucursales
SELECT * FROM [dbo].[Sucursales];
SELECT * FROM [dbo].[Ordenes];

SELECT su.Nombre AS NombreSucursal, AVG(ord.TotalCompra) AS Ingresos, AVG(KilometrosRecorrer) AS kmRecorridos 
FROM [dbo].[Ordenes] AS ord, [dbo].[Sucursales] AS su 
Where su.SucursalID = ord.SucursalID GROUP BY su.Nombre HAVING AVG(ord.TotalCompra) > 1000 ORDER BY kmRecorridos;





