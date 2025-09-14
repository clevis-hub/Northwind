-- Active: 1757663279224@@127.0.0.1@3306@northwind

USE northwind;
-- ExerciceNW.sql

--1. Liste des clients français (Nom, Adresse, Ville, Code postal, Pays)

SELECT ContactName, Address, City, PostalCode, Country
FROM Customers
WHERE Country = 'France';

--2. Liste des clients français dans le département 75 (Nom, Adresse, Ville, Code postal, Pays)

SELECT ContactName, Address, City, PostalCode, Country
FROM Customers
WHERE Country = 'France' AND PostalCode LIKE '75%';

--3. Combien y a-t-il de clients français

SELECT COUNT(*) as Nombre_de_clients_français
FROM Customers 
WHERE Country = 'France';

--4. Liste des produits (Id, Nom, Prix unitaire, unité en stock, niveau de réapprovisionnement, abandonné)

SELECT ProductID, ProductName, UnitPrice, UnitsInStock, ReorderLevel, Discontinued
FROM Products;

--5. Liste des produits dont le stock est inférieur au niveau de réapprovisionnement

SELECT ProductID, ProductName, UnitPrice, UnitsInStock, ReorderLevel, Discontinued
FROM Products
WHERE UnitsInStock < ReorderLevel;

--6. Liste des produits abandonnés

SELECT ProductID, ProductName, UnitPrice, UnitsInStock, ReorderLevel, Discontinued
FROM Products
WHERE Discontinued = 1;

--7. Quels sont les produits vendus par le fournisseur "Exotic Liquids"

SELECT ProductID, ProductName, UnitPrice, UnitsInStock, ReorderLevel, Discontinued
FROM Products
WHERE SupplierID = (
    SELECT SupplierID 
    FROM Suppliers 
    WHERE CompanyName = 'Exotic Liquids');

--8. Pour chaque fournisseur français, afficher le nombre de produits vendus, dans l’ordre décroissant

SELECT Suppliers.CompanyName, COUNT(Products.ProductID) AS Nombre_de_produits_vendus
FROM Suppliers
JOIN Products ON Suppliers.SupplierID = Products.SupplierID
WHERE Suppliers.Country = 'France'
GROUP BY Suppliers.CompanyName
ORDER BY Nombre_de_produits_vendus DESC;

--9. Afficher la liste des clients français ayant plus de 10 commandes

SELECT Customers.ContactName, COUNT(Orders.OrderID) AS Nombre_de_commandes
FROM Customers
JOIN Orders ON Customers.CustomerID = Orders.CustomerID
WHERE Customers.Country = 'France'
GROUP BY Customers.ContactName
HAVING COUNT(Orders.OrderID) > 10;

--10. Afficher la liste des clients ayant un chiffre d’affaires > 30000

SELECT Customers.ContactName, SUM(OrderDetails.UnitPrice * OrderDetails.Quantity) AS Chiffre_Affaires
FROM Customers
JOIN Orders ON Customers.CustomerID = Orders.CustomerID
JOIN OrderDetails ON Orders.OrderID = OrderDetails.OrderID
GROUP BY Customers.ContactName
HAVING SUM(OrderDetails.UnitPrice * OrderDetails.Quantity) > 30000;

--11. Afficher la liste des pays dont les clients ont passé commande de produits fournis par "Exotic Liquids"

SELECT DISTINCT Customers.Country
FROM Suppliers
JOIN Products ON Suppliers.SupplierID = Products.SupplierID
JOIN OrderDetails ON Products.ProductID = OrderDetails.ProductID
JOIN Orders ON OrderDetails.OrderID = Orders.OrderID
JOIN Customers ON Orders.CustomerID = Customers.CustomerID
WHERE Suppliers.CompanyName = 'Exotic Liquids';

--12. Montant des ventes de 1997

SELECT SUM(OrderDetails.UnitPrice * OrderDetails.Quantity) AS Montant_Ventes_1997
FROM Orders
JOIN OrderDetails ON Orders.OrderID = OrderDetails.OrderID
WHERE YEAR(Orders.OrderDate) = 1997;

--13. Montant des ventes de 1997 mois par mois

SELECT MONTH(Orders.OrderDate) AS Mois, SUM(OrderDetails.UnitPrice * OrderDetails.Quantity) AS Montant_Ventes
FROM Orders
JOIN OrderDetails ON Orders.OrderID = OrderDetails.OrderID
WHERE YEAR(Orders.OrderDate) = 1997
GROUP BY MONTH(Orders.OrderDate)
ORDER BY Mois;

--14. Depuis quelle date le client "Du monde entier" n’a plus commandé ?

SELECT MAX(Orders.OrderDate) AS Dernière_Commande
FROM Orders
JOIN Customers ON Orders.CustomerID = Customers.CustomerID
WHERE Customers.CompanyName = 'Du monde entier';

--15. Quel est le délai moyen de livraison en jours

SELECT AVG(DATEDIFF(ShippedDate, OrderDate)) AS Délai_Moyen_Livraison
FROM Orders
WHERE ShippedDate IS NOT NULL;