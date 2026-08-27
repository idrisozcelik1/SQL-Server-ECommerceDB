--TABLOLARIN OLUŞTURULMASI

CREATE TABLE Kategoriler
(
    KategoriID INT IDENTITY(1,1) PRIMARY KEY,

    KategoriAdi NVARCHAR(100) NOT NULL UNIQUE,

    Aciklama NVARCHAR(300) NULL,

    UstKategoriID INT NULL,

    Aktif BIT NOT NULL DEFAULT 1,

    OlusturmaTarihi DATETIME2 NOT NULL DEFAULT GETDATE(),

    CONSTRAINT FK_Kategori_UstKategori
        FOREIGN KEY (UstKategoriID)
        REFERENCES Kategoriler(KategoriID),

    CONSTRAINT CK_Kategori_UstKategori
        CHECK (UstKategoriID IS NULL OR UstKategoriID <> KategoriID)
);



CREATE TABLE Depolar
(
    DepoID INT IDENTITY(1,1) PRIMARY KEY,

    DepoAdi NVARCHAR(100) NOT NULL UNIQUE,

    Sehir NVARCHAR(50) NOT NULL,

    Ilce NVARCHAR(50) NOT NULL,

    Kapasite INT NOT NULL,

    SorumluCalisanID INT NOT NULL,

    AcilisTarihi DATE NOT NULL,

    Aktif BIT NOT NULL DEFAULT 1,

    FOREIGN KEY (SorumluCalisanID)
        REFERENCES Calisanlar(CalisanID),

    CONSTRAINT CK_Depo_Kapasite
        CHECK (Kapasite > 0)
);




CREATE TABLE Iadeler
(
    IadeID INT IDENTITY(1,1) PRIMARY KEY,

    SiparisID INT NOT NULL,

    UrunID INT NOT NULL,

    MusteriID INT NOT NULL,

    IadeTarihi DATETIME2 NOT NULL DEFAULT GETDATE(),

    IadeAdedi INT NOT NULL,

    IadeNedeni NVARCHAR(200) NOT NULL,

    Durum NVARCHAR(20) NOT NULL,

    OnayTarihi DATETIME2 NULL,

    IadeTutari DECIMAL(12,2) NOT NULL,

    FOREIGN KEY (SiparisID)
        REFERENCES Siparisler(SiparisID),

    FOREIGN KEY (UrunID)
        REFERENCES Urunler(UrunID),

    FOREIGN KEY (MusteriID)
        REFERENCES Musteriler(MusteriID),

    CONSTRAINT CK_Iade_Adet
        CHECK (IadeAdedi > 0),

    CONSTRAINT CK_Iade_Durum
        CHECK (Durum IN ('Bekliyor','Onaylandı','Reddedildi','Tamamlandı')),

    CONSTRAINT CK_Iade_Tutar
        CHECK (IadeTutari > 0),

    CONSTRAINT CK_Iade_OnayTarihi
        CHECK
        (
            (Durum = 'Bekliyor' AND OnayTarihi IS NULL)
            OR
            (Durum <> 'Bekliyor' AND OnayTarihi IS NOT NULL)
        )
);


CREATE TABLE Tedarikciler
(
    TedarikciID INT IDENTITY(1,1) PRIMARY KEY,

    FirmaAdi NVARCHAR(150) NOT NULL UNIQUE,

    YetkiliAdi NVARCHAR(50) NOT NULL,

    YetkiliSoyadi NVARCHAR(50) NOT NULL,

    Email NVARCHAR(150) NOT NULL UNIQUE,

    Telefon VARCHAR(15) NOT NULL UNIQUE,

    VergiNo CHAR(10) NOT NULL UNIQUE,

    KayitTarihi DATE NOT NULL DEFAULT GETDATE(),

    Aktif BIT NOT NULL DEFAULT 1,

    CONSTRAINT CK_Tedarikci_VergiNo
        CHECK (LEN(VergiNo) = 10)
);


CREATE TABLE Musteriler
(
    MusteriID INT IDENTITY(1,1) PRIMARY KEY,

    Ad NVARCHAR(50) NOT NULL,

    Soyad NVARCHAR(50) NOT NULL,

    Email NVARCHAR(150) NOT NULL UNIQUE,

    Telefon VARCHAR(15) UNIQUE,

    DogumTarihi DATE NULL,

    KayitTarihi DATETIME2 NOT NULL DEFAULT GETDATE(),

    MusteriTipi NVARCHAR(20) NOT NULL DEFAULT 'Bireysel',

    Aktif BIT NOT NULL DEFAULT 1,

    CONSTRAINT CK_Musteri_Tipi
        CHECK (MusteriTipi IN ('Bireysel','Kurumsal')),

    CONSTRAINT CK_Musteri_Dogum
        CHECK (DogumTarihi IS NULL OR DogumTarihi < CAST(GETDATE() AS DATE))
);


CREATE TABLE Adresler
(
    AdresID INT IDENTITY(1,1) PRIMARY KEY,

    MusteriID INT NOT NULL,

    AdresBasligi NVARCHAR(50) NOT NULL,

    Sehir NVARCHAR(50) NOT NULL,

    Ilce NVARCHAR(50) NOT NULL,

    AcikAdres NVARCHAR(300) NOT NULL,

    PostaKodu CHAR(5) NOT NULL,

    AdresTipi NVARCHAR(20) NOT NULL,

    VarsayilanMi BIT NOT NULL DEFAULT 0,

    FOREIGN KEY (MusteriID)
        REFERENCES Musteriler(MusteriID),

    CONSTRAINT CK_Adres_Tipi
        CHECK (AdresTipi IN ('Ev','İş','Fatura','Teslimat')),

    CONSTRAINT CK_Adres_Posta
        CHECK (LEN(PostaKodu) = 5)
);


CREATE TABLE Urunler
(
    UrunID INT IDENTITY(1,1) PRIMARY KEY,

    UrunAdi NVARCHAR(150) NOT NULL,

    SKU VARCHAR(30) NOT NULL UNIQUE,

    KategoriID INT NOT NULL,

    TedarikciID INT NOT NULL,

    UrunTipi NVARCHAR(20) NOT NULL,

    Fiyat DECIMAL(12,2) NOT NULL,

    IndirimOrani DECIMAL(5,2) NOT NULL DEFAULT 0,

    StokMiktari INT NULL,

    MinimumStok INT NULL,

    EklenmeTarihi DATETIME2 NOT NULL DEFAULT GETDATE(),

    Aktif BIT NOT NULL DEFAULT 1,

    FOREIGN KEY (KategoriID)
        REFERENCES Kategoriler(KategoriID),

    FOREIGN KEY (TedarikciID)
        REFERENCES Tedarikciler(TedarikciID),

    CONSTRAINT CK_Urun_Tipi
        CHECK (UrunTipi IN ('Fiziksel','Dijital')),

    CONSTRAINT CK_Urun_Fiyat
        CHECK (Fiyat > 0),

    CONSTRAINT CK_Urun_Indirim
        CHECK (IndirimOrani BETWEEN 0 AND 100),

    CONSTRAINT CK_Urun_Stok
        CHECK
        (
            (UrunTipi = 'Dijital' AND StokMiktari IS NULL AND MinimumStok IS NULL)
            OR
            (UrunTipi = 'Fiziksel' AND StokMiktari >= 0 AND MinimumStok >= 0)
        )
);



CREATE TABLE Calisanlar
(
    CalisanID INT IDENTITY(1,1) PRIMARY KEY,

    Ad NVARCHAR(50) NOT NULL,

    Soyad NVARCHAR(50) NOT NULL,

    Email NVARCHAR(150) NOT NULL UNIQUE,

    Telefon VARCHAR(15) UNIQUE,

    Departman NVARCHAR(50) NOT NULL,

    Pozisyon NVARCHAR(50) NOT NULL,

    IseGirisTarihi DATE NOT NULL,

    Maas DECIMAL(12,2) NOT NULL,

    Aktif BIT NOT NULL DEFAULT 1,

    YoneticiID INT NULL,

    FOREIGN KEY (YoneticiID)
        REFERENCES Calisanlar(CalisanID),

    CONSTRAINT CK_Calisan_Maas
        CHECK (Maas > 0),

    CONSTRAINT CK_Calisan_Departman
        CHECK (Departman IN
        ('Yönetim','Satış','Depo','Finans','IT','Müşteri Hizmetleri','Pazarlama'))
);





CREATE TABLE Siparisler
(
    SiparisID INT IDENTITY(1,1) PRIMARY KEY,

    SiparisNo VARCHAR(30) NOT NULL UNIQUE,

    MusteriID INT NOT NULL,

    AdresID INT NOT NULL,

    SiparisTarihi DATETIME2 NOT NULL DEFAULT GETDATE(),

    Durum NVARCHAR(30) NOT NULL,

    AraToplam DECIMAL(12,2) NOT NULL,

    IndirimTutari DECIMAL(12,2) NOT NULL DEFAULT 0,

    KargoUcreti DECIMAL(10,2) NOT NULL DEFAULT 0,

    GenelToplam AS
    (AraToplam - IndirimTutari + KargoUcreti) PERSISTED,

    FOREIGN KEY (MusteriID)
        REFERENCES Musteriler(MusteriID),

    FOREIGN KEY (AdresID)
        REFERENCES Adresler(AdresID),

    CONSTRAINT CK_Siparis_Durum
        CHECK (Durum IN
        ('Bekliyor','Hazırlanıyor','Kargoda','Teslim Edildi','İptal','İade')),

    CONSTRAINT CK_Siparis_AraToplam
        CHECK (AraToplam >= 0),

    CONSTRAINT CK_Siparis_Indirim
        CHECK (IndirimTutari >= 0),

    CONSTRAINT CK_Siparis_Kargo
        CHECK (KargoUcreti >= 0),

    CONSTRAINT CK_Siparis_IndirimKontrol
        CHECK (IndirimTutari <= AraToplam)
);






CREATE TABLE SiparisDetaylari
(
    SiparisDetayID INT IDENTITY(1,1) PRIMARY KEY,

    SiparisID INT NOT NULL,

    UrunID INT NOT NULL,

    Adet INT NOT NULL,

    BirimFiyat DECIMAL(12,2) NOT NULL,

    IndirimOrani DECIMAL(5,2) NOT NULL DEFAULT 0,

    SatirToplami AS
    (Adet * BirimFiyat * (1 - IndirimOrani / 100)) PERSISTED,

    FOREIGN KEY (SiparisID)
        REFERENCES Siparisler(SiparisID),

    FOREIGN KEY (UrunID)
        REFERENCES Urunler(UrunID),

    CONSTRAINT CK_Detay_Adet
        CHECK (Adet > 0),

    CONSTRAINT CK_Detay_Fiyat
        CHECK (BirimFiyat > 0),

    CONSTRAINT CK_Detay_Indirim
        CHECK (IndirimOrani BETWEEN 0 AND 100),

    CONSTRAINT UQ_Siparis_Urun
        UNIQUE (SiparisID,UrunID)
);



CREATE TABLE Kargolar
(
    KargoID INT IDENTITY(1,1) PRIMARY KEY,

    SiparisID INT NOT NULL UNIQUE,

    KargoFirmasi NVARCHAR(50) NOT NULL,

    TakipNo VARCHAR(50) UNIQUE,

    GonderimTarihi DATE NULL,

    TahminiTeslimTarihi DATE NULL,

    GercekTeslimTarihi DATE NULL,

    Durum NVARCHAR(30) NOT NULL,

    FOREIGN KEY (SiparisID)
        REFERENCES Siparisler(SiparisID),

    CONSTRAINT CK_Kargo_Durum
        CHECK (Durum IN
        ('Hazırlanıyor','Kargoda','Teslim Edildi','Teslim Edilemedi','İptal')),

    CONSTRAINT CK_Kargo_Takip
        CHECK
        (
            Durum IN ('Kargoda','Teslim Edildi','Teslim Edilemedi')
            AND TakipNo IS NOT NULL
            OR
            Durum IN ('Hazırlanıyor','İptal')
        ),

    CONSTRAINT CK_Kargo_Tarih
        CHECK
        (
            GercekTeslimTarihi IS NULL
            OR
            (GonderimTarihi IS NOT NULL
             AND GercekTeslimTarihi >= GonderimTarihi)
        )
);



CREATE TABLE Kuponlar
(
    KuponID INT IDENTITY(1,1) PRIMARY KEY,

    KuponKodu VARCHAR(30) NOT NULL UNIQUE,

    Aciklama NVARCHAR(200) NULL,

    IndirimOrani DECIMAL(5,2) NULL,

    IndirimTutari DECIMAL(10,2) NULL,

    MinimumSepetTutari DECIMAL(10,2) NOT NULL DEFAULT 0,

    BaslangicTarihi DATE NOT NULL,

    BitisTarihi DATE NOT NULL,

    KullanimLimiti INT NOT NULL,

    KullanilanAdet INT NOT NULL DEFAULT 0,

    Aktif BIT NOT NULL DEFAULT 1,

    CONSTRAINT CK_Kupon_Indirim
        CHECK
        (
            (IndirimOrani IS NOT NULL AND IndirimTutari IS NULL)
            OR
            (IndirimOrani IS NULL AND IndirimTutari IS NOT NULL)
        ),

    CONSTRAINT CK_Kupon_Oran
        CHECK (IndirimOrani IS NULL OR IndirimOrani BETWEEN 0 AND 100),

    CONSTRAINT CK_Kupon_Tutar
        CHECK (IndirimTutari IS NULL OR IndirimTutari > 0),

    CONSTRAINT CK_Kupon_Tarih
        CHECK (BitisTarihi >= BaslangicTarihi),

    CONSTRAINT CK_Kupon_Limit
        CHECK (KullanimLimiti > 0 AND KullanilanAdet >= 0 AND KullanilanAdet <= KullanimLimiti),

    CONSTRAINT CK_Kupon_Minimum
        CHECK (MinimumSepetTutari >= 0)
);


CREATE TABLE UrunYorumlari
(
    YorumID INT IDENTITY(1,1) PRIMARY KEY,

    UrunID INT NOT NULL,

    MusteriID INT NOT NULL,

    SiparisID INT NOT NULL,

    Puan INT NOT NULL,

    Yorum NVARCHAR(500) NULL,

    YorumTarihi DATETIME2 NOT NULL DEFAULT GETDATE(),

    OnaylandiMi BIT NOT NULL DEFAULT 0,

    FOREIGN KEY (UrunID)
        REFERENCES Urunler(UrunID),

    FOREIGN KEY (MusteriID)
        REFERENCES Musteriler(MusteriID),

    FOREIGN KEY (SiparisID)
        REFERENCES Siparisler(SiparisID),

    CONSTRAINT CK_Yorum_Puan
        CHECK (Puan BETWEEN 1 AND 5),

    CONSTRAINT UQ_Musteri_Urun_Yorum
        UNIQUE (MusteriID,UrunID)
);


