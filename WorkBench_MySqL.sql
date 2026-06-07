#Creo il Database;

CREATE DATABASE WorkBench_Epicode_MySqL;

#Uso il Database creato;

USE WorkBench_Epicode_MySqL;

#Creo le entità del database (Product, Region, Sales)

CREATE TABLE Product(
ProductID INT AUTO_INCREMENT PRIMARY KEY,
NomeProdotto VARCHAR(50),
NomeCategoria VARCHAR(50) );

CREATE TABLE Region(
RegionID INT AUTO_INCREMENT PRIMARY KEY,
NomeStato VARCHAR(50),
NomeRegione VARCHAR(50) );

CREATE TABLE Sales(
SalesID INT auto_increment Primary Key,
RegionID INT,
ProductID INT,
DataVendita Date,
Importo DECIMAL (18,2),
foreign key (ProductID) REFERENCES Product(ProductID),
foreign key (RegionID) REFERENCES Region(RegionID) );

#Popolo le entità:

INSERT INTO Product(ProductID,NomeProdotto,NomeCategoria) VALUES (1, 'CarteMagicTheGathering', 'TCG');

INSERT INTO Product (ProductID, NomeProdotto, NomeCategoria) VALUES
(20, 'PlayStation 5 Pro', 'Console'),
(2, 'Xbox Series X', 'Console'),
(3, 'Nintendo Switch OLED', 'Console'),
(4, 'Elden Ring: Shadow of the Erdtree', 'Giochi'),
(5, 'GTA VI', 'Giochi'),
(6, 'The Legend of Zelda: Tears of the Kingdom', 'Giochi'),
(7, 'EA Sports FC 26', 'Giochi'),
(8, 'Cyberpunk 2077', 'Giochi'),
(9, 'Final Fantasy VII Rebirth', 'Giochi'),
(10, 'Controller DualSense Edge', 'Accessori'),
(11, 'Xbox Elite Wireless Controller Series 2', 'Accessori'),
(12, 'Cuffie Pulse 3D Wireless', 'Accessori'),
(13, 'Nintendo Switch Pro Controller', 'Accessori'),
(14, 'Volante Logitech G29 Driving Force', 'Accessori'),
(15, 'Minecraft', 'Giochi'),
(16, 'Resident Evil 4 Remake', 'Giochi'),
(17, 'Hades II', 'Giochi'),
(18, 'Visore PlayStation VR2', 'Accessori'),
(19, 'Abbonamento PlayStation Plus 12 Mesi', 'Digital');

INSERT INTO Region (RegionID, NomeStato, NomeRegione) VALUES
(1, 'Italia', 'Lombardia'),
(2, 'Italia', 'Lazio'),
(3, 'Italia', 'Campania'),
(4, 'Italia', 'Veneto'),
(5, 'Italia', 'Toscana'),
(6, 'Germania', 'Baviera'),
(7, 'Germania', 'Berlino'),
(8, 'Francia', 'Île-de-France'),
(9, 'Francia', 'Provenza-Alpi-Costa Azzurra'),
(10, 'Spagna', 'Madrid'),
(11, 'Spagna', 'Catalogna'),
(12, 'Regno Unito', 'Inghilterra'),
(13, 'Regno Unito', 'Scozia'),
(14, 'Stati Uniti', 'California'),
(15, 'Stati Uniti', 'New York'),
(16, 'Stati Uniti', 'Texas'),
(17, 'Giappone', 'Kanto'),
(18, 'Giappone', 'Kansai'),
(19, 'Canada', 'Ontario'),
(20, 'Australia', 'Nuovo Galles del Sud');

INSERT INTO Sales (SalesID, RegionID, ProductID, DataVendita, Importo) VALUES
(1, 1, 1, '2026-01-10', 799.99),
(2, 2, 5, '2026-01-12', 79.99),
(3, 14, 2, '2026-01-15', 499.99),
(4, 17, 3, '2026-01-18', 349.99),
(5, 4, 4, '2026-02-02', 39.99),
(6, 6, 10, '2026-02-10', 239.99),
(7, 8, 6, '2026-02-14', 69.99),
(8, 12, 11, '2026-02-20', 179.99),
(9, 15, 1, '2026-03-01', 799.99),
(10, 3, 7, '2026-03-05', 74.99),
(11, 10, 19, '2026-03-12', 71.99),
(12, 18, 13, '2026-03-25', 69.99),
(13, 5, 8, '2026-04-02', 29.99),
(14, 19, 15, '2026-04-10', 19.99),
(15, 20, 14, '2026-04-18', 299.99),
(16, 7, 9, '2026-04-28', 79.99),
(17, 11, 12, '2026-05-05', 99.99),
(18, 13, 16, '2026-05-12', 49.99),
(19, 9, 17, '2026-05-20', 24.99),
(20, 16, 18, '2026-06-01', 599.99);

#Capisco se le chiavi primarie hanno valori nulli o duplicati nei record;
SELECT count(*) as ConteggioRighe,
COUNT(DISTINCT ProductID) as DistintaProdotti
FROM Product;

SELECT SalesID, count(*) as conteggiorighe
FROM Sales
GROUP BY SalesID
HAVING conteggiorighe > 1;

#Dal confronto dei due risultati si evince che non ci sono nè duplicati nè valori NULL;

#Eseguo la query che chiede:
#Esporre l’elenco delle transazioni indicando nel result set il codice documento, la data, il nome del prodotto, la categoria del prodotto, il nome dello stato, il nome della regione di vendita 
#e un campo booleano valorizzato in base alla condizione che siano passati più di 180 giorni dalla data vendita o meno (>180 -> True, <= 180 -> False)

SELECT 
s.SalesID
,s.DataVendita
,p.NomeProdotto
,p.NomeCategoria
,r.NomeStato
,r.NomeRegione
,Case 
      When datediff(CURDATE(),s.DataVendita) > 180 THEN 1 
      ELSE 0 
      END                                                       CampoBooleanoDiffDate
From Sales as s JOIN Product as p  ON s.ProductID = p.ProductID
JOIN Region as r ON r.RegionID = s.RegionID;

#3)	Esporre l’elenco dei prodotti che hanno venduto, in totale, una quantità maggiore della media delle vendite realizzate nell’ultimo anno censito. (ogni valore della condizione deve risultare da una query e non deve essere inserito a mano). Nel result set devono comparire solo il codice prodotto e il totale venduto.

#3a)In maniera DINAMICA ricavo l'anno di vendita con una query;

SELECT YEAR(MAX(DataVendita)) FROM Sales;

#3b) Calcolo la Media degli importi di vendita tramite un'altra query;

SELECT AVG(Importo) 
FROM Sales 
WHERE YEAR(DataVendita) = (SELECT YEAR(MAX(DataVendita)) FROM Sales);

#3c) imposto la query finale per dare il result set richiesto;

SELECT 
    ProductID, 
    SUM(Importo) AS TotaleVenduto
FROM 
    Sales
GROUP BY 
    ProductID
HAVING 
    SUM(Importo) > (
        SELECT media_anno 
        FROM (
            SELECT AVG(Importo) AS media_anno 
            FROM Sales 
            WHERE YEAR(DataVendita) = (SELECT YEAR(MAX(DataVendita)) FROM Sales)
        ) AS tabella_supporto
    );
    
    #4)	Esporre l’elenco dei soli prodotti venduti e per ognuno di questi il fatturato totale per anno. 
    
    SELECT 
    P.ProductID,
    P.NomeProdotto,
    YEAR(S.DataVendita) AS Anno,
    SUM(S.Importo) AS FatturatoTotale
FROM 
    Sales S JOIN 
    Product P ON S.ProductID = P.ProductID
GROUP BY 
    P.ProductID, 
    P.NomeProdotto, 
    YEAR(S.DataVendita);
    #5)	Esporre il fatturato totale per stato per anno. Ordina il risultato per data e per fatturato decrescente.
    SELECT 
    R.NomeStato,
    YEAR(S.DataVendita) AS Anno,
    SUM(S.Importo) AS FatturatoTotale
FROM 
    Sales S
INNER JOIN 
    Region R ON S.RegionID = R.RegionID
GROUP BY 
    R.NomeStato, 
    YEAR(S.DataVendita)
ORDER BY 
    Anno DESC, 
    FatturatoTotale DESC;
    
#Qual'è la categoria più venduta?

SELECT 
    P.NomeCategoria,
    COUNT(S.SalesID) AS NumeroVendite,
    SUM(S.Importo) AS FatturatoTotale
FROM 
    Sales S
INNER JOIN 
    Product P ON S.ProductID = P.ProductID
GROUP BY 
    P.NomeCategoria
ORDER BY 
    FatturatoTotale DESC;

#Ci sono prodotti invenduti?
#Io farei una JOIN e poi userei WHERE e cercherei i NULL;

SELECT 
    P.ProductID, 
    P.NomeProdotto, 
    P.NomeCategoria
FROM 
    Product P
LEFT JOIN 
    Sales S ON P.ProductID = S.ProductID
WHERE 
    S.ProductID IS NULL;
    
#Oppure potrei pensare di fare così, ma io userei la prima soluzione;

SELECT 
    ProductID, 
    NomeProdotto, 
    NomeCategoria
FROM 
    Product
WHERE 
    ProductID NOT IN (
        SELECT DISTINCT ProductID 
        FROM Sales 
        WHERE ProductID IS NOT NULL
    );

#Creo una view denormalizzata;

CREATE VIEW VistaProdottiDenormalizzata AS
SELECT 
    ProductID AS CodiceProdotto,
    NomeProdotto,
    NomeCategoria
FROM 
    Product;
    
#è richiesto di creare una view delle informazioni geografiche:

CREATE VIEW VistaGeografia AS
SELECT 
    RegionID AS CodiceRegione,
    NomeStato AS Stato,
    NomeRegione AS Regione
FROM 
    Region;
