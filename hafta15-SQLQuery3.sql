--hafta15 
-- Veritabanı/ Hafta15_PizzaciDB
DROP TABLE IF EXISTS Menu;
CREATE DATABASE Hafta15_PizzaciDB;
USE Hafta15_PizzaciDB;
--Tablo Adı
--tablo stünları PizzaAdi,Aciklama,Boyut,VejetaryenMi,Fiyat,EklemeTarihi
CREATE TABLE Menu
(
PizzaAdi NVARCHAR(100),     
Aciklama NVARCHAR(250), 
Boyut NVARCHAR(70),   
VejetaryenMi BIT,             
Fiyat DECIMAL(10,2),     
EklemeTarihi  DATE 
);
--eklenecek veriler vejetaryen, mevsim sebzeleri ve mozzarella,orta,200,00,1,2025-08-15
--eklenecek veriler tavuk sezar,ızgara tavuk,marul,sezar sosu,buyuk,239,00,0,2026-03-01

INSERT INTO Menu (PizzaAdi,Aciklama,Boyut,VejetaryenMi,Fiyat,EklemeTarihi) 
VALUES('vejetaryen','mevsim sebzeleri/mozzarella','orta',1,200.00,'2025-08-15');

INSERT INTO Menu (PizzaAdi,Aciklama,Boyut,VejetaryenMi,Fiyat,EklemeTarihi) 
VALUES('Tavuk sezar','ızgara tavuk/marul/sezar sosu','buyuk',0,239.00,'2026-03-01');

--seçilecek veri vejetaryen olmayan pizzanın adını,içeriğini,fiyatını ve boyutunu getiriniz
SELECT * FROM Menu;

SELECT PizzaAdi,Aciklama,Fiyat,Boyut FROM Menu WHERE VejetaryenMi=0;


