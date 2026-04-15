CREATE DATABASE DW_TechStore;
GO
USE DW_TechStore;
GO

CREATE TABLE Dim_Articulos (
    IdArticulo INT PRIMARY KEY IDENTITY(1,1),
    Descripcion NVARCHAR(120),
    Fabricante NVARCHAR(50),
    Clasificacion NVARCHAR(50),
    Precio DECIMAL(10,2)
);

CREATE TABLE Dim_Compradores (
    IdComprador INT PRIMARY KEY IDENTITY(1,1),
    NombreCompleto NVARCHAR(150),
    ZonaResidencia NVARCHAR(100),
    PerfilCliente NVARCHAR(50)
);

CREATE TABLE Dim_Fechas (
    IdFecha INT PRIMARY KEY,
    FechaExacta DATE,
    AnioTransaccion INT,
    MesTransaccion INT,
    MesTexto NVARCHAR(20),
    DiaSemana NVARCHAR(20)
);

CREATE TABLE Dim_Tiendas (
    IdTienda INT PRIMARY KEY IDENTITY(1,1),
    NombreLocal NVARCHAR(100),
    DireccionFisica NVARCHAR(150)
);

CREATE TABLE Fact_Transacciones (
    IdTransaccion INT PRIMARY KEY IDENTITY(1,1),
    IdArticulo INT REFERENCES Dim_Articulos(IdArticulo),
    IdComprador INT REFERENCES Dim_Compradores(IdComprador),
    IdFecha INT REFERENCES Dim_Fechas(IdFecha),
    IdTienda INT REFERENCES Dim_Tiendas(IdTienda),
    Unidades INT,
    SubTotal DECIMAL(10,2),
    ITBIS DECIMAL(10,2)
);
GO

INSERT INTO Dim_Fechas (IdFecha, FechaExacta, AnioTransaccion, MesTransaccion, MesTexto, DiaSemana)
VALUES 
(20260510, '2026-05-10', 2026, 5, 'Mayo', 'Domingo'),
(20260511, '2026-05-11', 2026, 5, 'Mayo', 'Lunes'),
(20260512, '2026-05-12', 2026, 5, 'Mayo', 'Martes');

INSERT INTO Dim_Articulos (Descripcion, Fabricante, Clasificacion, Precio)
VALUES 
('Laptop XPS 15', 'Dell', 'Computadoras', 85000.00),
('Monitor UltraWide 34"', 'LG', 'Periféricos', 25000.00),
('Teclado Mecánico K552', 'Redragon', 'Accesorios', 3200.00),
('Mouse Inalámbrico MX Master 3', 'Logitech', 'Accesorios', 6500.00),
('Disco Duro SSD 1TB', 'Kingston', 'Componentes', 4800.00);

INSERT INTO Dim_Compradores (NombreCompleto, ZonaResidencia, PerfilCliente)
VALUES 
('Carlos Mendoza', 'Naco', 'VIP'),
('Ana Julia Polanco', 'Arroyo Hondo', 'Regular'),
('Luis Miguel Corporán', 'Santo Domingo Este', 'Nuevo'),
('Sofía Batista', 'Herrera', 'Regular');

INSERT INTO Dim_Tiendas (NombreLocal, DireccionFisica)
VALUES 
('Store Principal Naco', 'Av. Tiradentes'),
('Sucursal Megacentro', 'Carretera Mella, SDE');

SELECT * FROM Dim_Articulos;
SELECT * FROM Dim_Compradores;

SELECT 
    Tabla_Principal = tp.name,
    Columna_Principal = cp.name,
    Tabla_Referenciada = tr.name,
    Columna_Referenciada = cr.name
FROM sys.foreign_key_columns fkc
INNER JOIN sys.tables tp ON fkc.parent_object_id = tp.object_id
INNER JOIN sys.tables tr ON fkc.referenced_object_id = tr.object_id
INNER JOIN sys.columns cp ON fkc.parent_object_id = cp.object_id AND fkc.parent_column_id = cp.column_id
INNER JOIN sys.columns cr ON fkc.referenced_object_id = cr.object_id AND fkc.referenced_column_id = cr.column_id
WHERE tp.name = 'Fact_Transacciones';

