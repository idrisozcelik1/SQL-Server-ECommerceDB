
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



--Sistemde müşterilerin bulunduğu benzersiz şehirleri listele.
SELECT adr.Sehir AS [Şehir], STRING_AGG(CONCAT(m.Ad, ' ', m.Soyad), ', ') AS [Müşteriler (Ad Soyad)]
FROM Adresler adr
INNER JOIN Musteriler m ON m.MusteriID = adr.MusteriID
GROUP BY adr.Sehir
ORDER BY adr.Sehir;


--Ürünleri şu şekilde sınıflandır:
SELECT UrunAdi, Fiyat,
	CASE
		WHEN Fiyat<5000 THEN 'Ucuz'
		WHEN Fiyat BETWEEN 5000 AND 20000 THEN 'Orta'
		WHEN Fiyat >= 20000 THEN 'Pahalı'
	END as 'Fiyat Kategorisi'
FROM Urunler


--Ürünlerin indirimli fiyatını hesapla.
SELECT UrunAdi, Fiyat as 'İndirmsiz Fiyat', IndirimOrani as 'İndirim Oranı',
       ((Fiyat*IndirimOrani)/100) as 'İndirim Miktarı',
	   (Fiyat-((Fiyat*IndirimOrani)/100)) as 'İndirimli Fiyat'
FROM Urunler;

--Stok miktarı NULL olan ürünlerde "Dijital Ürün" yazdır; diğerlerinde stok miktarını göster.



--Her müşterinin adını ve soyadını tek sütunda göster.



--Müşterilerin kayıt yılını göster.




--2024 yılında verilen siparişleri getir.



--Siparişlerin üzerinden kaç gün geçtiğini hesapla.




--İndirim uygulanmamış ürünleri bul.



--Ürünlerin durumunu şu şekilde göster:

Dijital → Dijital Ürün
Fiziksel ve stok 0 → Stok Yok
Fiziksel ve stok <= minimum stok → Kritik Stok
Diğer → Stok Norma