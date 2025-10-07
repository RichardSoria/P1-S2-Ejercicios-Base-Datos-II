# P1-S2-Ejercicios-Base-Datos-II
Este repositorio contiene un conjunto de 16 consultas SQL sobre la base de datos AdventureWorks2008R2, orientadas a practicar JOINs, filtrado, agregaciones y agrupaciones en escenarios típicos de RR. HH., Ventas, Producción y Compras
--
✅ Requisitos

Microsoft SQL Server y acceso a la base de datos AdventureWorks2008R2. El script inicia con USE AdventureWorks2008R2. [P1-S2-Ejercicios]

▶️ Cómo ejecutar

Abrir SQL Server Management Studio (SSMS) u otra herramienta compatible.
Ejecutar el archivo P1-S2-Ejercicios.sql completo o por bloques, según el numerado 1–16. [P1-S2-Ejercicios]

📁 Contenido del script

Archivo: P1-S2-Ejercicios.sql — contiene 16 ejercicios numerados con comentarios y alias descriptivos. [P1-S2-Ejercicios]

🔎 Listado de consultas incluidas

Empleados hombres solteros: unión HumanResources.Employee con Person.Person, filtrando Gender='M' y MaritalStatus='S'.

Empleados cuyo apellido inicia con “S”: filtro LastName LIKE 'S%' sobre Person.Person.

Empleados en “Manufacturing” y “Quality Assurance”: cruces entre Employee, EmployeeDepartmentHistory y Department con filtro por GroupName.

Direcciones de clientes individuales (consumidores finales): joins entre Sales.Customer, Person.Person, BusinessEntityAddress y Address, con PersonID IS NOT NULL.

Contactos por tienda: contactos, teléfonos y correos a partir de Sales.Store, BusinessEntityContact, Person, PersonPhone y EmailAddress.

Ventas totales por tienda: SUM(TotalDue) agrupado por Sales.Store.Name desde SalesOrderHeader.

Ventas por empleado por año: agregación SUM(TotalDue) con YEAR(OrderDate), uniendo SalesOrderHeader, SalesPerson, Employee y Person.

Productos por categoría, subcategoría y modelo: joins entre Product, ProductSubcategory, ProductCategory y ProductModel.

Descripciones por modelo de producto: ProductModel con ProductModelProductDescriptionCulture y ProductDescription.
Producto más vendido: TOP 1 por SUM(OrderQty) (descendente) usando SalesOrderDetail.

Producto menos vendido: TOP 1 por SUM(OrderQty) (ascendente).

Proveedores por ubicación: direcciones de Purchasing.Vendor via BusinessEntityAddress y Address.

Productos suministrados por proveedor: join Vendor → ProductVendor → Product.

Lista de materiales (BOM) multinivel para un producto padre 726: BillOfMaterials relacionando ProductAssemblyID y ComponentID.

Inventario de productos por ubicación: Product, ProductInventory y Location.

Órdenes de trabajo por producto: WorkOrder unido con Product para fechas y cantidades.
