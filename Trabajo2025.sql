CREATE DATABASE Trabajo2025
GO

USE Trabajo2025;
GO

CREATE TABLE Clientes (
    IdCliente INT IDENTITY(1,1) PRIMARY KEY,
    RazonSocial VARCHAR(150) NOT NULL,
    RUT VARCHAR(20) NOT NULL,
    Direccion VARCHAR(200) NOT NULL
);

INSERT INTO Clientes (RazonSocial, RUT, Direccion) VALUES
('Comercial Los Andes', '12345678-9', 'Av. Italia 1234'),
('Servicios Rocha SRL', '98765432-1', 'Gral. Flores 2580'),
('TecnoPlus Uruguay', '45678912-3', 'Bvar. Artigas 4500'),
('Distribuidora El Faro', '15975364-2', 'Av. Millán 3201'),
('Inversiones R y M', '75315948-7', 'Camino Maldonado 8920');

CREATE PROCEDURE ListarClientes
AS
BEGIN
    SELECT 
        IdCliente,
        RazonSocial,
        RUT,
        Direccion
    FROM Clientes
    ORDER BY IdCliente DESC;
END



CREATE PROCEDURE IngresarCliente
    @RazonSocial VARCHAR(150),
    @RUT VARCHAR(20),
    @Direccion VARCHAR(200)
AS
BEGIN
    INSERT INTO Clientes (RazonSocial, RUT, Direccion)
    VALUES (@RazonSocial, @RUT, @Direccion);
END


CREATE PROCEDURE EliminarCliente
    @Id INT
AS
BEGIN
    DELETE FROM Clientes
    WHERE IdCliente = @Id;
END


CREATE PROCEDURE ModificarCliente
    @IdCliente INT,
    @RazonSocial VARCHAR(150),
    @RUT VARCHAR(20),
    @Direccion VARCHAR(200)
AS
BEGIN
    UPDATE Clientes
    SET 
        RazonSocial = @RazonSocial,
        RUT = @RUT,
        Direccion = @Direccion
    WHERE IdCliente = @IdCliente;
END


CREATE PROCEDURE BuscarClientePorId
    @IdCliente INT
AS
BEGIN
    SELECT 
        IdCliente,
        RazonSocial,
        RUT,
        Direccion
    FROM Clientes
    WHERE IdCliente = @IdCliente;
END


CREATE TABLE FacturaVenta (
    IdFactura INT IDENTITY(1,1) PRIMARY KEY,
    NroFactura INT NOT NULL,
    IdCliente INT NOT NULL,
    IdProyecto INT NOT NULL,
    FechaInicio DATE NOT NULL
);

ALTER TABLE FacturaVenta
ADD 
    SubTotal DECIMAL(10,2) NOT NULL DEFAULT 0,
    IVA DECIMAL(10,2) NOT NULL DEFAULT 0,
    Total DECIMAL(10,2) NOT NULL DEFAULT 0,
    Descripcion VARCHAR(250) NOT NULL DEFAULT '';


    CREATE TABLE DetalleFactura (
    IdDetalle INT IDENTITY(1,1) PRIMARY KEY,
    IdFactura INT NOT NULL,
    Monto DECIMAL(10,2) NOT NULL,
    Descripcion VARCHAR(200) NOT NULL,
    FOREIGN KEY (IdFactura) REFERENCES FacturaVenta(IdFactura)
);

INSERT INTO FacturaVenta 
(NroFactura, IdCliente, IdProyecto, FechaInicio, SubTotal, IVA, Total, Descripcion)
VALUES
(1001, 1, 10, '2025-01-05', 1500, 315, 1815, 'Factura de servicios gráficos'),
(1002, 2, 11, '2025-01-10', 1150, 241.50, 1391.50, 'Servicios de programación'),
(1003, 3, 12, '2025-02-01', 1500, 315, 1815, 'Proyecto de marketing'),
(1004, 4, 13, '2025-02-10', 1100, 231, 1331, 'Soporte técnico y mantenimiento'),
(1005, 5, 14, '2025-03-03', 1150, 241.50, 1391.50, 'Diseño corporativo');


INSERT INTO DetalleFactura (IdFactura, Monto, Descripcion)
VALUES
(1, 300, 'Diseño de logo'),
(1, 450, 'Diseño gráfico avanzado'),
(1, 250, 'Impresión digital')


INSERT INTO DetalleFactura (IdFactura, Monto, Descripcion)
VALUES
(2, 500, 'Desarrollo web'),
(2, 250, 'Corrección de errores'),
(2, 200, 'Mantenimiento mensual')


INSERT INTO DetalleFactura (IdFactura, Monto, Descripcion)
VALUES
(3, 700, 'Publicidad en redes'),
(3, 300, 'Diseño de campaña'),
(3, 200, 'Gestión de anuncios')


INSERT INTO DetalleFactura (IdFactura, Monto, Descripcion)
VALUES
(4, 400, 'Mantenimiento sistema'),
(4, 200, 'Limpieza de hardware'),
(4, 150, 'Instalación de software')


INSERT INTO DetalleFactura (IdFactura, Monto, Descripcion)
VALUES
(5, 300, 'Diseño de logo'),
(5, 250, 'Branding corporativo'),
(5, 200, 'Manual de identidad')



CREATE OR ALTER PROCEDURE InsertarFacturaVenta
(
    @IdCliente INT,
    @NroFactura INT,
    @IdProyecto INT,
    @FechaInicio DATE,
    @SubTotal DECIMAL(10,2),
    @IVA DECIMAL(10,2),
    @Total DECIMAL(10,2),
    @Descripcion VARCHAR(250),
    @NuevoIdFactura INT OUTPUT
)
AS
BEGIN
    INSERT INTO FacturaVenta
    (
        IdCliente, NroFactura, IdProyecto, FechaInicio,
        SubTotal, IVA, Total, Descripcion
    )
    VALUES
    (
        @IdCliente, @NroFactura, @IdProyecto, @FechaInicio,
        @SubTotal, @IVA, @Total, @Descripcion
    );

    SET @NuevoIdFactura = SCOPE_IDENTITY();
END



CREATE OR ALTER PROCEDURE InsertarDetalleFactura
(
    @IdFactura INT,
    @Monto DECIMAL(10,2),
    @Descripcion VARCHAR(200)
)
AS
BEGIN
    INSERT INTO DetalleFactura (IdFactura, Monto, Descripcion)
    VALUES (@IdFactura, @Monto, @Descripcion);
END



CREATE OR ALTER PROCEDURE ListarFacturas
AS
BEGIN
    SELECT 
        f.IdFactura,
        f.NroFactura,
        f.IdCliente,
        f.IdProyecto,
        f.FechaInicio,
        f.SubTotal,
        f.IVA,
        f.Total,
        f.Descripcion,
        d.IdDetalle,
        d.Monto AS DetalleMonto,
        d.Descripcion AS DetalleDescripcion
    FROM FacturaVenta f
    LEFT JOIN DetalleFactura d ON f.IdFactura = d.IdFactura
    ORDER BY f.IdFactura;
END


CREATE OR ALTER PROCEDURE ListarFacturaVenta
AS
BEGIN
    SELECT 
        IdFactura,
        NroFactura,
        IdCliente,
        IdProyecto,
        FechaInicio,
        SubTotal,
        IVA,
        Total,
        Descripcion
    FROM FacturaVenta
    ORDER BY IdFactura;
END


CREATE TABLE Proyecto (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    IdCliente INT NOT NULL REFERENCES Clientes(IdCliente),
    NombreProyecto VARCHAR(100) NOT NULL,
    Tipo VARCHAR(50),
    FechaInicio DATE NOT NULL,
    PresupuestoInicial DECIMAL(10,2) NOT NULL,
    FechaFinPlanificada DATE,
    FechaFin DATE,
    Estado VARCHAR(20)
);


INSERT INTO Proyecto 
(IdCliente, NombreProyecto, Tipo, FechaInicio, PresupuestoInicial, FechaFinPlanificada, FechaFin, Estado)
VALUES
(1, 'Sistema de Ventas', 'Software', '2024-01-10', 15000.00, '2024-06-10', NULL, 'En Progreso'),
(2, 'Página Web Corporativa', 'Web', '2024-02-15', 8000.00, '2024-04-30', NULL, 'En Progreso'),
(3, 'Aplicación Móvil', 'App', '2024-03-01', 22000.00, '2024-09-01', NULL, 'Pendiente'),
(4, 'Sistema de Inventario', 'Software', '2024-01-20', 12000.50, '2024-05-20', NULL, 'En Progreso'),
(5, 'Rediseño de Marca', 'Marketing', '2024-04-05', 5000.00, '2024-06-15', NULL, 'Pendiente');


CREATE PROCEDURE ListarProyectos
AS
BEGIN
    SELECT 
        P.Id,
        P.NombreProyecto,
        P.Tipo,
        P.FechaInicio,
        P.PresupuestoInicial,
        P.FechaFinPlanificada,
        P.FechaFin,
        P.Estado,
        C.RazonSocial AS Cliente
    FROM Proyecto P
    INNER JOIN Clientes C ON P.IdCliente = C.IdCliente
    ORDER BY P.Id DESC;
END


CREATE PROCEDURE IngresarProyecto
    @IdCliente INT,
    @NombreProyecto VARCHAR(100),
    @Tipo VARCHAR(50),
    @FechaInicio DATE,
    @PresupuestoInicial DECIMAL(10,2),
    @FechaFinPlanificada DATE,
    @FechaFin DATE,
    @Estado VARCHAR(20)
AS
BEGIN
    INSERT INTO Proyecto
    (IdCliente, NombreProyecto, Tipo, FechaInicio, PresupuestoInicial, FechaFinPlanificada, FechaFin, Estado)
    VALUES
    (@IdCliente, @NombreProyecto, @Tipo, @FechaInicio, @PresupuestoInicial, @FechaFinPlanificada, @FechaFin, @Estado);
END


CREATE PROCEDURE EliminarProyecto
    @Id INT
AS
BEGIN
    DELETE FROM Proyecto
    WHERE Id = @Id;
END


CREATE PROCEDURE ModificarProyecto
    @Id INT,
    @IdCliente INT,
    @NombreProyecto VARCHAR(100),
    @Tipo VARCHAR(50),
    @FechaInicio DATE,
    @PresupuestoInicial DECIMAL(10,2),
    @FechaFinPlanificada DATE,
    @FechaFin DATE,
    @Estado VARCHAR(20)
AS
BEGIN
    UPDATE Proyecto
    SET 
        IdCliente = @IdCliente,
        NombreProyecto = @NombreProyecto,
        Tipo = @Tipo,
        FechaInicio = @FechaInicio,
        PresupuestoInicial = @PresupuestoInicial,
        FechaFinPlanificada = @FechaFinPlanificada,
        FechaFin = @FechaFin,
        Estado = @Estado
    WHERE Id = @Id;
END


