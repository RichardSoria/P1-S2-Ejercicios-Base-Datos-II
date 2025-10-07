USE AdventureWorks2008R2
GO

-- 1.	Indicar el listado de los empleados del sexo masculino y que son solteros
SELECT HRE.BusinessEntityID AS IDEmpleado,
PPE.FirstName AS Nombre,
PPE.LastName AS Apellido, 
HRE.JobTitle AS Cargo
FROM HumanResources.Employee AS HRE
INNER JOIN PERSON.Person AS PPE ON 
HRE.BusinessEntityID = PPE.BusinessEntityID
WHERE HRE.Gender = 'M' AND HRE.MaritalStatus = 'S'

-- 2.	Empleados cuyo apellido sea con la letra "S".
SELECT HRE.BusinessEntityID AS IDEmpleado,
PPE.FirstName AS Nombre,
PPE.LastName AS Apellido, 
HRE.JobTitle AS Cargo
FROM HumanResources.Employee AS HRE
INNER JOIN PERSON.Person AS PPE ON 
HRE.BusinessEntityID = PPE.BusinessEntityID
WHERE PPE.LastName LIKE 'S%'

--3.	Mostrar a todos los empleados que se encuentran en el departamento de manufactura y de aseguramiento de la calidad.
SELECT HRD.Name AS Departamento, PPE.FirstName AS Nombre,
PPE.LastName AS Apellido, HRE.JobTitle AS Cargo 
FROM HumanResources.Employee AS HRE
INNER JOIN Person.Person AS PPE ON
HRE.BusinessEntityID = PPE.BusinessEntityID
INNER JOIN HumanResources.EmployeeDepartmentHistory AS HRH ON
HRE.BusinessEntityID = HRH.BusinessEntityID
INNER JOIN HumanResources.Department AS HRD ON
HRD.DepartmentID = HRH.DepartmentID
WHERE HRD.GroupName IN('Manufacturing', 'Quality Assurance')

-- 4.	Mostrar datos de dirección de clientes individuales (consumidores finales):
SELECT SCR.CustomerID AS IDCliente,
PPE.FirstName AS Nombre,
PPE.LastName AS Apellido,
PAS.AddressLine1 AS Direccion1,
PAS.City AS Ciudad,
PAS.PostalCode AS CodigoPostal
FROM Sales.Customer AS SCR
INNER JOIN Person.Person AS PPE ON
SCR.PersonID = PPE.BusinessEntityID
INNER JOIN Person.BusinessEntityAddress AS PBEA ON
PPE.BusinessEntityID = PBEA.BusinessEntityID
INNER JOIN Person.Address AS PAS ON
PAS.AddressID = PBEA.AddressID
WHERE SCR.PersonID IS NOT NULL

-- 5.	Mostrar los contactos de tienda por tienda:
SELECT SST.Name AS Tienda,
PPE.FirstName AS NombreContacto,
PPE.LastName AS ApellidoContacto,
PPP.PhoneNumber AS NumeroContacto,
PEA.EmailAddress AS EmailContacto
FROM Sales.Store AS SST
INNER JOIN Person.BusinessEntityContact AS PBEC ON
SST.BusinessEntityID = PBEC.BusinessEntityID
INNER JOIN Person.Person AS PPE ON
PBEC.PersonID = PPE.BusinessEntityID
INNER JOIN Person.PersonPhone AS PPP 
ON PPE.BusinessEntityID = PPP.BusinessEntityID
INNER JOIN Person.EmailAddress AS PEA ON
PPE.BusinessEntityID = PEA.BusinessEntityID

-- 6.	Mostrar las Ventas totales por tienda.
SELECT SST.Name AS NombreTienda, SUM(SOH.TotalDue) AS TotalVenta
FROM Sales.SalesOrderHeader AS SOH
INNER JOIN Sales.Customer AS SCU ON
SOH.CustomerID = SCU.CustomerID
INNER JOIN Sales.Store AS SST ON
SCU.StoreID = SST.BusinessEntityID
GROUP BY SST.Name

-- 7.	La suma de las ventas realizadas por cada empleado, y agrupadas por año
SELECT PPE.FirstName as Nombre,
PPE.LastName as Apellido,
YEAR(SOH.OrderDate) AS Anio,
SUM(SOH.TotalDue) AS TotalVentas
FROM Sales.SalesOrderHeader AS SOH
INNER JOIN Sales.SalesPerson AS SSP ON
SOH.SalesPersonID = SSP.BusinessEntityID
INNER JOIN HumanResources.Employee AS HRE ON
SSP.BusinessEntityID = HRE.BusinessEntityID
INNER JOIN Person.Person AS PPE ON
HRE.BusinessEntityID = PPE.BusinessEntityID
GROUP BY PPE.FirstName, PPE.LastName, YEAR(SOH.OrderDate)
ORDER BY Anio, TotalVentas DESC;

-- 8.	Mostrar productos por categoría, subcategoría y modelo.
SELECT PP.Name AS NombreProducto,
PPC.Name AS Categoria,
PSC.Name AS Subcategoria,
PPM.Name AS Modelo
FROM Production.Product AS PP
INNER JOIN Production.ProductSubcategory AS PSC ON
PP.ProductSubcategoryID = PSC.ProductSubcategoryID
INNER JOIN Production.ProductCategory AS PPC ON
PSC.ProductCategoryID = PPC.ProductCategoryID
INNER JOIN Production.ProductModel AS PPM ON
PP.ProductModelID = PPM.ProductModelID

-- 9.	Mostrar las descripciones de los productos por modelo de producto
SELECT PPM.Name AS Modelo,
PPD.Description AS Descripcion
FROM Production.ProductModel AS PPM
INNER JOIN Production.ProductModelProductDescriptionCulture AS PDC ON
PPM.ProductModelID = PDC.ProductModelID
INNER JOIN Production.ProductDescription AS PPD ON
PDC.ProductDescriptionID = PPD.ProductDescriptionID

-- 10.	Mostrar El producto más vendido.
SELECT TOP 1 PP.Name AS NombreProducto,
SUM(SOD.OrderQty) AS CantidadVendida
FROM Production.Product AS PP
INNER JOIN Sales.SalesOrderDetail AS SOD ON
PP.ProductID = SOD.ProductID
GROUP BY PP.Name
ORDER BY CantidadVendida DESC

-- 11.	Mostrar El producto menos vendido.
SELECT TOP 1 PP.Name AS NombreProducto,
SUM(SOD.OrderQty) AS CantidadVendida
FROM Production.Product AS PP
INNER JOIN Sales.SalesOrderDetail AS SOD ON
PP.ProductID = SOD.ProductID
GROUP BY PP.Name
ORDER BY CantidadVendida ASC

-- 12.	Mostrar proveedores por ubicación.
SELECT PHV.Name AS NombreProveedor,
PAS.AddressLine1 AS Direccion1,
PAS.City AS Ciudad,
PAS.PostalCode AS CodigoPostal
FROM Purchasing.Vendor AS PHV
INNER JOIN Person.BusinessEntityAddress AS BEA ON
PHV.BusinessEntityID = BEA.BusinessEntityID
INNER JOIN Person.Address AS PAS ON
BEA.AddressID = PAS.AddressID

-- 13.	Mostrar productos suministrados por los proveedores
SELECT PHV.Name AS NombreProveedor,
PP.Name AS Producto
FROM Purchasing.Vendor AS PHV
INNER JOIN Purchasing.ProductVendor AS PPV ON
PHV.BusinessEntityID = PPV.BusinessEntityID
INNER JOIN Production.Product AS PP ON
PPV.ProductID = PP.ProductID

-- 14.	Mostrar una lista de materiales de varios niveles para un determinado producto padre.
SELECT BOM.ProductAssemblyID AS ProductoPadreID,
PP1.Name AS ProductoPadre,
BOM.ComponentID AS ComponenteID,
PP2.Name AS Componente,
BOM.BOMLevel AS NivelComponente
FROM Production.Product AS PP1
INNER JOIN Production.BillOfMaterials AS BOM ON
PP1.ProductID = BOM.ProductAssemblyID
INNER JOIN Production.Product AS PP2 ON
PP2.ProductID = BOM.ComponentID
WHERE BOM.ProductAssemblyID = 726

-- 15.	Mostrar el inventario de productos
SELECT PP.ProductID AS ProductoID,
PP.Name AS Producto,
PP.ProductNumber AS NumeroProducto,
PLN.Name AS UbicacionProducto,
PPI.Quantity AS Cantidad
FROM Production.Product AS PP
INNER JOIN Production.ProductInventory AS PPI ON
PP.ProductID = PPI.ProductID
INNER JOIN Production.Location AS PLN ON
PPI.LocationID = PLN.LocationID

-- 16.	Mostrar los pedidos de trabajo por producto
SELECT PP.ProductID AS ProductoID,
PP.Name AS Producto,
PWO.StartDate AS FechaInicioPedido,
PWO.EndDate AS FechaFinalizacionPedido,
PWO.OrderQty AS CantidadPedido
FROM Production.Product AS PP
INNER JOIN Production.WorkOrder AS PWO ON
PP.ProductID = PWO.ProductID