

SELECT * FROM Adresler;
SELECT * FROM Calisanlar;
SELECT * FROM Depolar;
SELECT * FROM Iadeler;
SELECT * FROM Kargolar; 
SELECT * FROM Kategoriler;
SELECT * FROM Kuponlar; 
SELECT * FROM Musteriler;
SELECT * FROM SiparisDetaylari;
SELECT * FROM Siparisler;
SELECT * FROM Tedarikciler;
SELECT * FROM Urunler;
SELECT * FROM UrunYorumlari; 

 --Sistemdeki tüm müşterileri listele.
SELECT * FROM Musteriler;

 --Sadece adı, soyadı ve e-posta adresini göster.
SELECT Ad as 'Müşteri Adı', Soyad as 'Müşteri Soyadı', Email as 'Müşteri E-posta' 
FROM Musteriler;


 --Fiyatı 10.000 TL'den fazla olan ürünleri getir.
 SELECT UrunAdi as 'Ürün Adı', Fiyat as 'Ürün Fiyatı'
 FROM Urunler
 WHERE Fiyat>10000;


--Fiyatı 5.000 ile 20.000 TL arasında olan ürünleri getir.
 SELECT UrunAdi as 'Ürün Adı', Fiyat as 'Ürün Fiyatı'
 FROM Urunler
 WHERE Fiyat BETWEEN 5000 AND 20000;


 --Elektronik kategorisindeki ürünleri getir.
 SELECT * FROM Kategoriler WHERE KategoriAdi='Elektronik';


 --Fiziksel ürün olup stok miktarı 20'den fazla olan ürünleri getir.
 SELECT * FROM Urunler WHERE UrunTipi='Fiziksel' AND StokMiktari>20;


  --İndirim oranı %20 veya daha fazla olan ürünleri getir.
SELECT * FROM Urunler WHERE IndirimOrani>=20;


--İstanbul veya Ankara'da bulunan müşterileri getir.
SELECT m.Ad as 'Müşteri Adı', m.Soyad as 'Müşteri Soyadı', adr.Sehir as 'Müşteri Şehri'
FROM Musteriler m 
INNER JOIN Adresler adr ON m.MusteriID=adr.MusteriID
WHERE adr.Sehir IN('İstanbul','Ankara');


--E-posta adresi gmail.com ile biten müşterileri getir.
SELECT * FROM Musteriler 
WHERE Email LIKE '%gmail.com'; 


--Sistemdeki en pahalı 5 ürünü getir.
SELECT TOP 5 * FROM Urunler
ORDER BY Fiyat DESC;

