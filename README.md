# 🛡️ ELK Stack ile SOC Log Analiz ve SIEM Laboratuvarı

Bu projede, Docker üzerinde entegre bir ELK Stack (Elasticsearch, Logstash, Kibana) mimarisi kurularak yerel bir Siber Güvenlik Operasyon Merkezi (SOC) laboratuvarı oluşturulmuştur. Yazılan simülatör üzerinden akan canlı siber saldırı logları anlık olarak analiz edilmektedir.

## 🚀 Proje Mimarisi & Bileşenleri

- **Log Üretimi (Log Simulator):** `log_generator.sh` kabuk betiği yardımıyla altyapıya yönelik rastgele ve sürekli log akışı sağlanmıştır. Simülatör; SSH (Port 22), Web (Port 80/443), Veri Tabanı (Port 3306) ve diğer kritik servislere yönelik Brute Force, Nmap port taraması ve yetkisiz admin giriş denemelerini simüle eder.
- **Log Toplama ve Filtreleme (Logstash):** Üretilen ham loglar Logstash konfigürasyonu (`logstash.conf`) ile anlık yakalanır. Düzenli ifadeler (Regex/Grok) kullanılarak `IP`, `Port`, `Analiz Mesajı` ve `Durum (Kritik/Uyarı/Başarılı)` gibi anlamlı alanlara (fields) ayrıştırılır变化 ve Elasticsearch'e indekslenir.
- **Görselleştirme ve İzleme (Kibana SOC Dashboard):** Canlı akan veriler, özelleştirilmiş bir SOC Dashboard paneli üzerinde görselleştirilmiştir.

## 📊 Canlı SOC Dashboard Görünümü

Aşağıdaki panel üzerinde aktif izleme modunda siber olay seviyeleri (Kritik %45.71, Uyarı %25.71, Başarılı %28.57), hedef alınan port analizleri ve Brute Force/Nmap gibi saldırı kalıpları anlık olarak takip edilebilmektedir:

![Kibana SOC Dashboard](dashboard.png)

## 🛠️ Kurulum ve Canlı Çalıştırma

1. Bu depoyu yerel makinenize klonlayın:
```bash
   git clone [https://github.com/iremcoban20/SOC-Log-Analysis-ELK.git](https://github.com/iremcoban20/SOC-Log-Analysis-ELK.git)
   cd siber-laboratuvar
