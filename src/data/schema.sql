-- Ege Damla Zeytinyağı - Tedarikçi Karnesi Veritabanı Şeması

CREATE TABLE IF NOT EXISTS kullanicilar (
    kullanici_id INTEGER PRIMARY KEY AUTOINCREMENT,
    kullanici_adi TEXT NOT NULL UNIQUE,
    sifre_hash TEXT NOT NULL,
    rol TEXT NOT NULL CHECK (rol IN ('SatinAlma', 'KaliteDepo', 'Yonetici'))
);

CREATE TABLE IF NOT EXISTS tedarikciler (
    tedarikci_id INTEGER PRIMARY KEY AUTOINCREMENT,
    firma_adi TEXT NOT NULL,
    kategori TEXT NOT NULL,
    sehir TEXT,
    aktif_mi INTEGER DEFAULT 1
);

CREATE TABLE IF NOT EXISTS malzemeler (
    malzeme_id INTEGER PRIMARY KEY AUTOINCREMENT,
    malzeme_kodu TEXT NOT NULL UNIQUE,
    malzeme_adi TEXT NOT NULL,
    birim TEXT NOT NULL,
    kritiklik_seviyesi INTEGER CHECK (kritiklik_seviyesi BETWEEN 1 AND 5)
);

CREATE TABLE IF NOT EXISTS teklifler (
    teklif_id INTEGER PRIMARY KEY AUTOINCREMENT,
    tedarikci_id INTEGER NOT NULL,
    malzeme_id INTEGER NOT NULL,
    teklif_tarihi DATE NOT NULL,
    birim_fiyat REAL NOT NULL,
    navlun REAL DEFAULT 0,
    teslim_suresi_gun INTEGER,
    tahmini_tco REAL,
    FOREIGN KEY (tedarikci_id) REFERENCES tedarikciler(tedarikci_id),
    FOREIGN KEY (malzeme_id) REFERENCES malzemeler(malzeme_id)
);

CREATE TABLE IF NOT EXISTS siparisler (
    siparis_id INTEGER PRIMARY KEY AUTOINCREMENT,
    tedarikci_id INTEGER NOT NULL,
    malzeme_id INTEGER NOT NULL,
    siparis_tarihi DATE NOT NULL,
    planlanan_teslim_tarihi DATE NOT NULL,
    siparis_miktari REAL NOT NULL,
    birim_fiyat REAL NOT NULL,
    navlun_maliyeti REAL DEFAULT 0,
    FOREIGN KEY (tedarikci_id) REFERENCES tedarikciler(tedarikci_id),
    FOREIGN KEY (malzeme_id) REFERENCES malzemeler(malzeme_id)
);

CREATE TABLE IF NOT EXISTS teslimat_kalite (
    kayit_id INTEGER PRIMARY KEY AUTOINCREMENT,
    siparis_id INTEGER NOT NULL UNIQUE,
    gerceklesen_teslim_tarihi DATE NOT NULL,
    teslim_edilen_miktar REAL NOT NULL,
    hatali_miktar REAL DEFAULT 0,
    kalitesizlik_maliyeti REAL DEFAULT 0,
    FOREIGN KEY (siparis_id) REFERENCES siparisler(siparis_id)
);

CREATE TABLE IF NOT EXISTS karne_sonuclari (
    karne_id INTEGER PRIMARY KEY AUTOINCREMENT,
    tedarikci_id INTEGER NOT NULL,
    donem TEXT NOT NULL,
    otif_orani REAL,
    ppm_degeri REAL,
    toplam_tco REAL,
    ahp_skoru REAL,
    kraljic_sinifi TEXT,
    FOREIGN KEY (tedarikci_id) REFERENCES tedarikciler(tedarikci_id)
);