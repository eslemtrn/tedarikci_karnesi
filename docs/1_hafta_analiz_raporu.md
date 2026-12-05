B02 - Ege Damla Zeytinyağı: Tedarikçi Karnesi ve Karar Destek Sistemi
1. Hafta Kontrol Noktası: Sistem Analizi ve Veri Modeli

 1. Problem Analizi ve Kapsam
Ege Damla Zeytinyağı üretim tesisinde zeytin, ambalaj (cam şişe, teneke) ve etiket tedarikçilerinin performansı dağınık tablolarla takip edilmektedir. Geciken teslimatlar dolum hattını durdurmakta, yüksek asitli veya hatalı partiler kalite kaybına yol açmakta ve gizli maliyetler (iade, yeniden işleme, hat duruşu) yalnızca birim fiyat odaklı alım kararlarını yanıltmaktadır.

Bu sistem; tedarikçi teslimat ve kalite verilerini merkezi bir SQLite veritabanında toplayarak OTIF, PPM, TCO, AHP ve Kraljic Matrisi yöntemleriyle objektif tedarikçi karneleri oluşturmayı amaçlar.

---

 2. Aktör ve Süreç Şeması (Rol Bazlı Erişim)
Sistemde 3 temel aktör görev alır:
1. Satın Alma Uzmanı: Yeni tedarikçi ve ürün kartı tanımlar, sipariş (PO) açar, AHP kriter ağırlıklarını belirler ve Kraljic matrisine göre tedarikçi stratejisi seçer.
2. Kalite Kontrol / Depo Sorumlusu: Gelen sevkiyatların teslim tarihini, eksiksiz miktarını, kusurlu parça adedini (PPM) ve red/kabul durumunu sisteme işler.
3. Yönetici (İzleyici): Tedarikçi karnelerini, dönemlik trend grafiklerini ve risk uyarılarını salt-okunur modda inceler, PDF/Excel çıktı alır.

**Temel İş Akışı:**
Tedarikçi & Malzeme Tanımı ➔ Satın Alma Siparişi (PO) ➔ Mal Kabul & Kalite Muayenesi ➔ KPI Hesaplama (OTIF, PPM, TCO) ➔ AHP Skorlama & Kraljic Konumlandırma

---

### 3. Kavramsal Veri Modeli (ER İlişkileri)
* **KULLANICILAR (1) ── (N) SIPARISLER:** Bir satın alma uzmanı birden fazla sipariş oluşturabilir.
* **TEDARIKCILER (1) ── (N) SIPARISLER:** Bir tedarikçiye ait birden fazla satın alma siparişi bulunur.
* **MALZEMELER (1) ── (N) SIPARISLER:** Bir hammadde/ambalaj kalemi farklı siparişlerde yer alabilir.
* **SIPARISLER (1) ── (1) TESLIMAT_KALITE:** Her siparişin bir mal kabul ve kalite muayene kaydı vardır.
* **TEDARIKCILER (1) ── (N) KARNE_SONUCLARI:** Her tedarikçi için dönem bazlı hesaplanan OTIF, PPM, TCO, AHP skoru ve Kraljic sınıfı saklanır.

---

### 4. Tedarik Zinciri Kavramları

| **OTIF** *(On-Time In-Full)* | `(Zamanında ve Tam Teslim Edilen Sipariş / Toplam Sipariş) × 100` | Teslimat güvenilirliğini ölçer; üretim hattı duruş riskini önceden gösterir. |
| **PPM** *(Parts Per Million)* | `(Hatalı Birim Sayısı / Toplam Gelen Birim) × 1.000.000` | Hammadde ve ambalaj kusur oranını milyon başına hata cinsinden standartlaştırır. |
| **TCO** *(Toplam Sahip Olma Maliyeti)* | `Birim Fiyat × Miktar + Navlun + Kalitesizlik/İade Maliyeti` | Ucuz görünen ancak gizli maliyeti yüksek tedarikçileri ortaya çıkarır. |
| **AHP** *(Analitik Hiyerarşi Prosesi)* | İkili karşılaştırma matrisi ile kriter ağırlıkları (`w1, w2, w3`) ve Tutarlılık Oranı (`CR < 0.10`) | Öznel öncelikleri matematiksel ağırlıklara dönüştürerek bileşik karne puanı üretir. |
| **Kraljic Portföy Matrisi** | **X Ekseni:** Tedarik Riski (OTIF/PPM) — **Y Ekseni:** Kâr Etkisi (Harcama/TCO) | Tedarikçileri *Stratejik, Darboğaz, Kaldıraç, Rutin* olarak 4 gruba ayırır. |