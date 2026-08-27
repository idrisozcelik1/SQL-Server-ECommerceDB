SELECT * FROM Adresler;
SELECT * FROM Calisanlar;
SELECT * FROM Depolar;
SELECT * FROM Iadeler;
SELECT * FROM Kargolar; -
SELECT * FROM Kategoriler;
SELECT * FROM Kuponlar; -
SELECT * FROM Musteriler;
SELECT * FROM SiparisDetaylari;
SELECT * FROM Siparisler;
SELECT * FROM Tedarikciler;
SELECT * FROM Urunler;
SELECT * FROM UrunYorumlari; 






--VERİLERİN GİRİLMESİ

INSERT INTO Kategoriler
(KategoriAdi, Aciklama, UstKategoriID, Aktif)
VALUES
('Elektronik','Elektronik ürünler',NULL,1),
('Telefon','Cep telefonları',1,1),
('Bilgisayar','Laptop ve masaüstü bilgisayarlar',1,1),
('Tablet','Tablet ürünleri',1,1),
('Ev Yaşam','Ev ürünleri',NULL,1),
('Mobilya','Ev mobilyaları',5,1),
('Mutfak','Mutfak ürünleri',5,1),
('Spor','Spor ürünleri',NULL,1),
('Giyim','Giyim ürünleri',NULL,1),
('Erkek Giyim','Erkek kıyafetleri',9,1),
('Kadın Giyim','Kadın kıyafetleri',9,1),
('Kitap','Kitap ve yayınlar',NULL,1),
('Dijital Ürünler','Dijital olarak satılan ürünler',NULL,1),
('Yazılım','Yazılım lisansları',13,1),
('Aksesuar','Elektronik aksesuarlar',1,1);


INSERT INTO UrunYorumlari
(UrunID,MusteriID,SiparisID,Puan,Yorum,OnaylandiMi)
VALUES
(1,1,1,5,'Telefon çok başarılı.',1),
(2,2,2,4,'Performansı iyi.',1),
(4,3,3,4,'Fiyatına göre iyi.',1),
(5,4,4,5,'Tablet çok güzel.',1),
(6,5,5,4,'Rahat bir koltuk.',1),
(7,6,6,2,'Masa beklediğim gibi değildi.',1),
(9,7,7,5,'Spor için çok iyi.',1),
(11,8,8,5,'Mont çok kaliteli.',1),
(12,9,9,5,'Eğitim oldukça faydalı.',1),
(13,10,10,4,'Videolar güzel.',1),
(14,11,11,5,'Lisans sorunsuz çalıştı.',1),
(15,12,12,3,'Mouse ortalama.',1),
(1,13,13,4,'Genel olarak başarılı.',1),
(10,14,14,3,'Beden biraz küçük.',0),
(3,15,15,5,'Laptop mükemmel.',1);



INSERT INTO Tedarikciler
(FirmaAdi,YetkiliAdi,YetkiliSoyadi,Email,Telefon,VergiNo)
VALUES
('Tekno AŞ','Ali','Kaya','ali@tekno.com','02120000001','1000000001'),
('Mega Elektronik','Burak','Demir','burak@mega.com','02120000002','1000000002'),
('Nova Teknoloji','Cem','Yılmaz','cem@nova.com','02120000003','1000000003'),
('Dijital Dünya','Derya','Çelik','derya@dijital.com','02120000004','1000000004'),
('EvKonsept','Eren','Şahin','eren@evkonsept.com','02120000005','1000000005'),
('Mobilya Center','Fatma','Kurt','fatma@mobilya.com','02120000006','1000000006'),
('Mutfak Dünyası','Gökhan','Aksoy','gokhan@mutfak.com','02120000007','1000000007'),
('SporMarket','Hakan','Arslan','hakan@spor.com','02120000008','1000000008'),
('Moda Tekstil','İrem','Polat','irem@moda.com','02120000009','1000000009'),
('ErkekModa','Kaan','Öztürk','kaan@erkekmoda.com','02120000010','1000000010'),
('KadınModa','Leyla','Aydın','leyla@kadınmoda.com','02120000011','1000000011'),
('Yayın Dünyası','Murat','Taş','murat@yayin.com','02120000012','1000000012'),
('DigiStore','Nehir','Koç','nehir@digistore.com','02120000013','1000000013'),
('SoftwareHub','Onur','Yıldız','onur@software.com','02120000014','1000000014'),
('AksesuarPro','Seda','Ergin','seda@aksesuar.com','02120000015','1000000015');



INSERT INTO Musteriler
(Ad,Soyad,Email,Telefon,DogumTarihi,MusteriTipi)
VALUES
('Ahmet','Yılmaz','ahmet@gmail.com','05310000001','1995-04-12','Bireysel'),
('Ayşe','Demir','ayse@gmail.com','05310000002','1998-07-21','Bireysel'),
('Mehmet','Kaya','mehmet@gmail.com','05310000003','1990-02-10','Bireysel'),
('Zeynep','Çelik','zeynep@gmail.com','05310000004','1997-11-05','Bireysel'),
('Burak','Şahin','burak@gmail.com','05310000005','1993-06-18','Bireysel'),
('Elif','Arslan','elif@gmail.com','05310000006','2000-01-25','Bireysel'),
('Can','Aydın','can@gmail.com','05310000007','1992-09-14','Bireysel'),
('Merve','Kurt','merve@gmail.com','05310000008','1999-03-08','Bireysel'),
('ABC Teknoloji','Ltd','abc@abc.com','02160000001',NULL,'Kurumsal'),
('XYZ Yazılım','AŞ','xyz@xyz.com','02160000002',NULL,'Kurumsal'),
('Nova İnşaat','AŞ','nova@insaat.com','02160000003',NULL,'Kurumsal'),
('Delta Lojistik','Ltd','delta@lojistik.com','02160000004',NULL,'Kurumsal'),
('Emre','Koç','emre@gmail.com','05310000009','1996-05-20','Bireysel'),
('Seda','Polat','seda@gmail.com','05310000010','1994-10-30','Bireysel'),
('Hakan','Taş','hakan@gmail.com','05310000011','1988-12-12','Bireysel');



INSERT INTO Adresler
(MusteriID,AdresBasligi,Sehir,Ilce,AcikAdres,PostaKodu,AdresTipi,VarsayilanMi)
VALUES
(1,'Ev','İstanbul','Kadıköy','Bağdat Caddesi No:10','34710','Ev',1),
(2,'Ev','Ankara','Çankaya','Tunalı Hilmi Caddesi No:20','06680','Ev',1),
(3,'İş','İstanbul','Beşiktaş','Barbaros Bulvarı No:30','34353','İş',1),
(4,'Ev','İzmir','Bornova','Kazım Dirik Mah. No:40','35100','Ev',1),
(5,'Ev','Kocaeli','Gebze','Osman Yılmaz Mah. No:50','41400','Ev',1),
(6,'Ev','Bursa','Nilüfer','İzmir Yolu No:60','16120','Ev',1),
(7,'İş','Antalya','Muratpaşa','Lara Caddesi No:70','07100','İş',1),
(8,'Ev','Adana','Seyhan','Atatürk Caddesi No:80','01060','Ev',1),
(9,'Merkez','İstanbul','Ümraniye','Organize Sanayi No:90','34776','İş',1),
(10,'Merkez','Ankara','Sincan','Teknopark No:100','06930','İş',1),
(11,'Merkez','Bursa','Osmangazi','Sanayi Caddesi No:110','16040','İş',1),
(12,'Merkez','Kocaeli','İzmit','Liman Caddesi No:120','41040','İş',1),
(13,'Ev','Samsun','Atakum','Atatürk Bulvarı No:130','55200','Ev',1),
(14,'Ev','Eskişehir','Tepebaşı','İnönü Caddesi No:140','26130','Ev',1),
(15,'Ev','Konya','Selçuklu','Yeni İstanbul Caddesi No:150','42100','Ev',1);



INSERT INTO Urunler
(UrunAdi,SKU,KategoriID,TedarikciID,UrunTipi,Fiyat,IndirimOrani,StokMiktari,MinimumStok)
VALUES
('iPhone 15','TEL-001',2,1,'Fiziksel',54999,5,24,5),
('Samsung Galaxy S24','TEL-002',2,2,'Fiziksel',47999,10,18,5),
('MacBook Air M3','LAP-001',3,3,'Fiziksel',62999,3,12,3),
('Lenovo ThinkPad','LAP-002',3,4,'Fiziksel',38999,8,30,5),
('iPad Air','TAB-001',4,3,'Fiziksel',29999,5,16,4),
('Ofis Koltuğu','MOB-001',6,5,'Fiziksel',8999,15,8,2),
('Çalışma Masası','MOB-002',6,6,'Fiziksel',12999,10,6,2),
('Air Fryer','MUT-001',7,7,'Fiziksel',5999,12,20,5),
('Koşu Bandı','SPR-001',8,8,'Fiziksel',21999,7,4,2),
('Erkek Mont','GIM-001',10,9,'Fiziksel',3499,20,35,8),
('Kadın Mont','GIM-002',11,11,'Fiziksel',4299,25,28,7),
('SQL Server Eğitim Paketi','DIG-001',14,14,'Dijital',7999,30,NULL,NULL),
('C# Eğitim Videosu','DIG-002',14,14,'Dijital',2999,10,NULL,NULL),
('Windows Lisansı','DIG-003',14,13,'Dijital',5999,0,NULL,NULL),
('Kablosuz Mouse','AKS-001',15,15,'Fiziksel',1299,5,75,15);



INSERT INTO Calisanlar
(Ad,Soyad,Email,Telefon,Departman,Pozisyon,IseGirisTarihi,Maas,YoneticiID)
VALUES
('Ali','Kaya','ali@sirket.com','05010000001','Yönetim','Genel Müdür','2018-01-10',120000,NULL),
('Burak','Demir','burak@sirket.com','05010000002','IT','Yazılım Uzmanı','2021-03-15',65000,1),
('Cem','Yılmaz','cem@sirket.com','05010000003','IT','Kıdemli Yazılımcı','2019-05-20',85000,1),
('Derya','Çelik','derya@sirket.com','05010000004','Satış','Satış Uzmanı','2022-01-10',42000,1),
('Eren','Şahin','eren@sirket.com','05010000005','Satış','Satış Uzmanı','2023-04-12',39000,4),
('Fatma','Kurt','fatma@sirket.com','05010000006','Finans','Muhasebe Uzmanı','2020-07-18',52000,1),
('Gökhan','Aksoy','gokhan@sirket.com','05010000007','Depo','Depo Sorumlusu','2019-09-01',48000,1),
('Hakan','Arslan','hakan@sirket.com','05010000008','Depo','Depo Personeli','2023-02-15',32000,7),
('İrem','Polat','irem@sirket.com','05010000009','Pazarlama','Pazarlama Uzmanı','2021-11-10',50000,1),
('Kaan','Öztürk','kaan@sirket.com','05010000010','Müşteri Hizmetleri','Destek Uzmanı','2022-06-01',37000,1),
('Leyla','Aydın','leyla@sirket.com','05010000011','Satış','Satış Uzmanı','2024-01-15',35000,4),
('Murat','Taş','murat@sirket.com','05010000012','Depo','Depo Personeli','2024-02-01',30000,7),
('Nehir','Koç','nehir@sirket.com','05010000013','IT','Sistem Uzmanı','2020-04-20',72000,1),
('Onur','Yıldız','onur@sirket.com','05010000014','Finans','Finans Uzmanı','2019-08-12',58000,1),
('Seda','Ergin','seda@sirket.com','05010000015','Pazarlama','Pazarlama Yöneticisi','2018-06-25',68000,1);



INSERT INTO Depolar
(DepoAdi,Sehir,Ilce,Kapasite,SorumluCalisanID,AcilisTarihi)
VALUES
('İstanbul Merkez','İstanbul','Tuzla',10000,7,'2018-01-01'),
('Ankara Depo','Ankara','Sincan',8000,8,'2019-03-15'),
('İzmir Depo','İzmir','Bornova',7500,12,'2020-05-10'),
('Bursa Depo','Bursa','Nilüfer',6500,7,'2021-02-20'),
('Kocaeli Depo','Kocaeli','Gebze',12000,8,'2018-07-12'),
('Antalya Depo','Antalya','Kepez',5000,12,'2022-01-05'),
('Adana Depo','Adana','Seyhan',4500,7,'2022-06-18'),
('Samsun Depo','Samsun','Tekkeköy',4000,8,'2023-01-10'),
('Konya Depo','Konya','Selçuklu',5500,12,'2023-03-15'),
('Trabzon Depo','Trabzon','Ortahisar',3000,7,'2023-06-20'),
('Eskişehir Depo','Eskişehir','Tepebaşı',3500,8,'2023-08-01'),
('Mersin Depo','Mersin','Akdeniz',4000,12,'2023-10-10'),
('Gaziantep Depo','Gaziantep','Şehitkamil',5000,7,'2024-01-15'),
('Kayseri Depo','Kayseri','Melikgazi',4500,8,'2024-03-01'),
('Diyarbakır Depo','Diyarbakır','Bağlar',3000,12,'2024-05-15');



INSERT INTO Siparisler
(SiparisNo,MusteriID,AdresID,SiparisTarihi,Durum,AraToplam,IndirimTutari,KargoUcreti)
VALUES
('SIP-2024-0001',1,1,'2024-01-05','Teslim Edildi',54999,2000,0),
('SIP-2024-0002',2,2,'2024-01-08','Teslim Edildi',47999,3000,0),
('SIP-2024-0003',3,3,'2024-01-12','Kargoda',38999,1000,150),
('SIP-2024-0004',4,4,'2024-01-15','Hazırlanıyor',29999,1500,100),
('SIP-2024-0005',5,5,'2024-01-20','Teslim Edildi',8999,500,100),
('SIP-2024-0006',6,6,'2024-01-25','İptal',12999,0,0),
('SIP-2024-0007',7,7,'2024-02-01','Kargoda',21999,2000,250),
('SIP-2024-0008',8,8,'2024-02-05','Teslim Edildi',4299,500,100),
('SIP-2024-0009',9,9,'2024-02-10','Teslim Edildi',7999,1000,0),
('SIP-2024-0010',10,10,'2024-02-15','Hazırlanıyor',2999,0,0),
('SIP-2024-0011',11,11,'2024-02-20','Bekliyor',5999,500,100),
('SIP-2024-0012',12,12,'2024-03-01','Teslim Edildi',1299,100,100),
('SIP-2024-0013',13,13,'2024-03-05','Kargoda',54999,5000,0),
('SIP-2024-0014',14,14,'2024-03-10','İade',3499,300,100),
('SIP-2024-0015',15,15,'2024-03-15','Teslim Edildi',62999,6000,0);



INSERT INTO SiparisDetaylari
(SiparisID,UrunID,Adet,BirimFiyat,IndirimOrani)
VALUES
(1,1,1,54999,5),
(2,2,1,47999,10),
(3,4,1,38999,8),
(4,5,1,29999,5),
(5,6,1,8999,15),
(6,7,1,12999,10),
(7,9,1,21999,7),
(8,11,1,4299,25),
(9,12,1,7999,30),
(10,13,1,2999,10),
(11,14,1,5999,0),
(12,15,2,1299,5),
(13,1,1,54999,5),
(14,10,1,3499,20),
(15,3,1,62999,3);




INSERT INTO Odemeler
(SiparisID,OdemeTarihi,OdemeYontemi,Tutar,Durum,IslemNo)
VALUES
(1,'2024-01-05','Kredi Kartı',52999,'Başarılı','TXN001'),
(2,'2024-01-08','Banka Kartı',44999,'Başarılı','TXN002'),
(3,'2024-01-12','Kredi Kartı',38149,'Başarılı','TXN003'),
(4,NULL,'Kredi Kartı',28600,'Bekliyor',NULL),
(5,'2024-01-20','Kapıda Ödeme',8599,'Başarılı','TXN005'),
(6,'2024-01-25','Kredi Kartı',12999,'İade Edildi','TXN006'),
(7,'2024-02-01','Dijital Cüzdan',20249,'Başarılı','TXN007'),
(8,'2024-02-05','Kredi Kartı',3899,'Başarılı','TXN008'),
(9,'2024-02-10','Havale',6999,'Başarılı','TXN009'),
(10,NULL,'Kredi Kartı',2999,'Bekliyor',NULL),
(11,'2024-02-20','Banka Kartı',5599,'Başarılı','TXN011'),
(12,'2024-03-01','Kredi Kartı',2568,'Başarılı','TXN012'),
(13,'2024-03-05','Kredi Kartı',49999,'Başarılı','TXN013'),
(14,'2024-03-10','Kredi Kartı',3299,'İade Edildi','TXN014'),
(15,'2024-03-15','Havale',56999,'Başarılı','TXN015');



INSERT INTO Kargolar
(SiparisID,KargoFirmasi,TakipNo,GonderimTarihi,TahminiTeslimTarihi,GercekTeslimTarihi,Durum)
VALUES
(1,'Yurtiçi Kargo','YK001','2024-01-06','2024-01-08','2024-01-08','Teslim Edildi'),
(2,'Aras Kargo','AK002','2024-01-09','2024-01-12','2024-01-11','Teslim Edildi'),
(3,'MNG Kargo','MG003','2024-01-13','2024-01-16',NULL,'Kargoda'),
(4,'Sürat Kargo','SK004',NULL,NULL,NULL,'Hazırlanıyor'),
(5,'PTT Kargo','PT005','2024-01-21','2024-01-24','2024-01-24','Teslim Edildi'),
(6,'Yurtiçi Kargo','YK006','2024-01-26','2024-01-29',NULL,'İptal'),
(7,'Aras Kargo','AK007','2024-02-02','2024-02-05',NULL,'Kargoda'),
(8,'MNG Kargo','MG008','2024-02-06','2024-02-09','2024-02-09','Teslim Edildi'),
(9,'Sürat Kargo','SK009','2024-02-11','2024-02-14','2024-02-13','Teslim Edildi'),
(10,'Yurtiçi Kargo','YK010',NULL,NULL,NULL,'Hazırlanıyor'),
(11,'Aras Kargo','AK011','2024-02-21','2024-02-24',NULL,'Kargoda'),
(12,'PTT Kargo','PT012','2024-03-02','2024-03-05','2024-03-05','Teslim Edildi'),
(13,'MNG Kargo','MG013','2024-03-06','2024-03-09',NULL,'Kargoda'),
(14,'Sürat Kargo','SK014','2024-03-11','2024-03-14','2024-03-14','Teslim Edildi'),
(15,'Yurtiçi Kargo','YK015','2024-03-16','2024-03-19','2024-03-18','Teslim Edildi');



INSERT INTO Kuponlar
(KuponKodu,Aciklama,IndirimOrani,IndirimTutari,MinimumSepetTutari,BaslangicTarihi,BitisTarihi,KullanimLimiti,KullanilanAdet)
VALUES
('HOSGELDIN20','Yeni müşterilere özel',20,NULL,500,'2024-01-01','2024-12-31',1000,125),
('ELEKTRONIK10','Elektronik ürünlerde',10,NULL,1000,'2024-01-01','2024-06-30',500,230),
('500TLINDIR','500 TL indirim',NULL,500,3000,'2024-02-01','2024-05-31',200,80),
('YAZ15','Yaz kampanyası',15,NULL,750,'2024-06-01','2024-08-31',750,400),
('SPOR25','Spor ürünleri',25,NULL,500,'2024-03-01','2024-09-30',300,90),
('MODA30','Moda kampanyası',30,NULL,1000,'2024-04-01','2024-07-31',400,150),
('100TLINDIR','100 TL indirim',NULL,100,750,'2024-05-01','2024-06-30',500,220),
('KASIM20','Kasım indirimi',20,NULL,1000,'2024-11-01','2024-11-30',2000,0),
('BLACK40','Black Friday',40,NULL,2000,'2024-11-25','2024-11-30',1000,0),
('YILBASI15','Yılbaşı kampanyası',15,NULL,500,'2024-12-20','2025-01-05',1000,0),
('VIP25','VIP müşteriler',25,NULL,1500,'2024-01-01','2024-12-31',100,75),
('APP10','Mobil uygulama',10,NULL,250,'2024-01-01','2024-12-31',5000,1450),
('DIGITAL50','Dijital ürün',50,NULL,100,'2024-02-01','2024-12-31',300,100),
('200TLINDIR','200 TL indirim',NULL,200,1500,'2024-07-01','2024-10-31',500,250),
('SONFIRSAT35','Son fırsat',35,NULL,750,'2024-09-01','2024-09-30',200,200);



INSERT INTO UrunYorumlari
(UrunID,MusteriID,SiparisID,Puan,Yorum,OnaylandiMi)
VALUES
(1,1,1,5,'Telefon çok başarılı.',1),
(2,2,2,4,'Performansı iyi.',1),
(4,3,3,4,'Fiyatına göre iyi.',1),
(5,4,4,5,'Tablet çok güzel.',1),
(6,5,5,4,'Rahat bir koltuk.',1),
(7,6,6,2,'Masa beklediğim gibi değildi.',1),
(9,7,7,5,'Spor için çok iyi.',1),
(11,8,8,5,'Mont çok kaliteli.',1),
(12,9,9,5,'Eğitim oldukça faydalı.',1),
(13,10,10,4,'Videolar güzel.',1),
(14,11,11,5,'Lisans sorunsuz çalıştı.',1),
(15,12,12,3,'Mouse ortalama.',1),
(1,13,13,4,'Genel olarak başarılı.',1),
(10,14,14,3,'Beden biraz küçük.',0),
(3,15,15,5,'Laptop mükemmel.',1);




INSERT INTO Iadeler
(SiparisID,UrunID,MusteriID,IadeTarihi,IadeAdedi,IadeNedeni,Durum,OnayTarihi,IadeTutari)
VALUES
(14,10,14,'2024-03-15',1,'Beden uygun değil','Tamamlandı','2024-03-17',2799),
(7,9,7,'2024-02-10',1,'Ürün arızalı','Onaylandı','2024-02-12',20249),
(5,6,5,'2024-01-25',1,'Beklentiyi karşılamadı','Reddedildi','2024-01-28',7649),
(2,2,2,'2024-01-15',1,'Farklı ürün geldi','Tamamlandı','2024-01-17',43199),
(1,1,1,'2024-01-10',1,'Vazgeçildi','Onaylandı','2024-01-12',52249),
(3,4,3,'2024-01-18',1,'Hasarlı geldi','Bekliyor',NULL,35879),
(8,11,8,'2024-02-12',1,'Beden sorunu','Tamamlandı','2024-02-14',3224),
(9,12,9,'2024-02-18',1,'İçerik beklentiyi karşılamadı','Onaylandı','2024-02-20',5599),
(11,14,11,'2024-02-25',1,'Lisans problemi','Bekliyor',NULL,5999),
(12,15,12,'2024-03-08',1,'Arızalı','Tamamlandı','2024-03-10',1234),
(13,1,13,'2024-03-12',1,'Hasarlı ürün','Onaylandı','2024-03-14',52249),
(15,3,15,'2024-03-20',1,'Performans beklentisi','Bekliyor',NULL,61099),
(4,5,4,'2024-02-01',1,'Ekran sorunu','Reddedildi','2024-02-05',28499),
(10,13,10,'2024-02-20',1,'İçerik sorunu','Onaylandı','2024-02-22',2699),
(6,7,6,'2024-02-01',1,'Sipariş iptal edildi','Tamamlandı','2024-02-03',11699);