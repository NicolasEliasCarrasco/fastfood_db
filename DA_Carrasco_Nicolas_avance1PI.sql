-- PASO 1: CREAR LA BD
CREATE DATABASE FastFood_DB
ON
(
	NAME = 'FastFoodDB_Data',
	FILENAME = 'C:\SQL_BD\FastFoodDB_Data.mdf',
	SIZE = 50MB,
	MAXSIZE = 1GB,
	FILEGROWTH = 5MB
)
LOG ON
(
	NAME = 'Carrera_BD_Log',
	FILENAME = 'C:\SQL_BD\FastFoodDB_Data.ldf',
	SIZE = 25MB,
	MAXSIZE = 256MB,
	FILEGROWTH = 5MB
)
;

USE FastFood_DB
;
-- PASOS 2 Y 3 CREAR TABLAS Y COLUMNAS

CREATE TABLE Categorias
(
	CategoriaID INT PRIMARY KEY IDENTITY(1,1),
	Nombre nvarchar(100) NOT NULL
)
;

--Productos
CREATE TABLE Productos
(
	ProductID INT PRIMARY KEY IDENTITY,
	Nombre nvarchar(100) NOT NULL,
	CategoriaID INT,
	Precio DECIMAL(10,2) NOT NULL,
	FOREIGN KEY(CategoriaID) References Categorias(CategoriaID),
	STOCK INT NOT NULL
)
;

--Sucursales
CREATE TABLE Sucursales
(
	SucursalID INT PRIMARY KEY IDENTITY,
	Nombre nvarchar(100) NOT NULL,
	Direccion nvarchar(200),
)
;

--Empleados
CREATE TABLE Empleados
(
	EmpleadoID INT PRIMARY KEY IDENTITY,
	Nombre nvarchar(100) NOT NULL,
	Posicion NVARCHAR (200) NOT NULL,
	Departamento NVARCHAR (100) NOT NULL,
	SucursalID INT,
	Rol NVARCHAR(100) NOT NULL,
	FOREIGN KEY (SucursalID) REFERENCES Sucursales(SucursalID)
)
;

--Clientes
CREATE TABLE Clientes
(
	ClienteID INT PRIMARY KEY IDENTITY,
	Nombre nvarchar(100) NOT NULL,
	Direccion VARCHAR(100) NOT NULL
)
;

--Orden
CREATE TABLE OrigenOrden
(
	OrigenID INT PRIMARY KEY IDENTITY,
	Descripcion nvarchar(255) NOT NULL
)
;

--Tipo de Pago
CREATE TABLE TiposPago
(
	TipoPagoID INT PRIMARY KEY IDENTITY(1,1),
	Descripcion nvarchar(100) NOT NULL
)
;

--Mensajero
CREATE TABLE Mensajeros
(
	MensajeroID INT PRIMARY KEY IDENTITY,
	Nombre nvarchar(100) NOT NULL,
	EsExterno BIT NOT NULL --CUANDO EL VALOR ES 1, ES EXTERNO. SI ES 0, ES EMPLEADO--
)
;

--Ordenes
CREATE TABLE Ordenes
(
	OrdenID INT PRIMARY KEY IDENTITY,
	ClienteID INT,
	EmpleadoID INT,
	SucursalID INT,
	MensajeroID INT,
	TipoPagoID INT,
	OrigenID INT,
	HorarioVenta NVARCHAR(100) NOT NULL, --MAÑANA, TARDE O NOCHE
	TotalCompra DECIMAL (10, 2) NOT NULL,
	FechaDespacho DATETIME,
	FechaEntrega DATETIME,
	FechaOrdenLista DATETIME,
	FOREIGN KEY (ClienteID) REFERENCES Clientes(ClienteID),
	FOREIGN KEY (EmpleadoID) REFERENCES Empleados(EmpleadoID),
	FOREIGN KEY (SucursalID) REFERENCES Sucursales(SucursalID),
	FOREIGN KEY (MensajeroID) REFERENCES Mensajeros(MensajeroID),
	FOREIGN KEY (TipoPagoID) REFERENCES TiposPago(TipoPagoID),
	FOREIGN KEY (OrigenID) REFERENCES OrigenOrden(OrigenID),

)
;

--Detalle de las ordenes
CREATE TABLE DetalleOrdenes
(
	OrdenID INT,
	ProductID INT,
	Cantidad INT,
	Precio DECIMAL (10,2),
	FOREIGN KEY (OrdenID) REFERENCES Ordenes(OrdenID),
	FOREIGN KEY (ProductID) REFERENCES Productos(ProductID),
	PRIMARY KEY (OrdenID, ProductID)
)