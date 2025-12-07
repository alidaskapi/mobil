import Foundation
import FirebaseFirestore

// 1. MODEL: Veritabanındaki bir bildirimin Swift dilindeki karşılığı
struct Incident: Identifiable {
    var id: String
    var baslik: String
    var aciklama: String
    var tur: String
    var durum: String
    var tarih: Date
    var kullanici_id: String
}

// 2. VIEWMODEL: Verileri çeken ve listeyi yöneten sınıf
class IncidentViewModel: ObservableObject {
    @Published var incidents = [Incident]() // Ekranda gösterilecek liste
    
    private var db = Firestore.firestore()
    
    // Verileri çekme fonksiyonu
    func fetchData() {
        // "incidents" koleksiyonunu dinle
        // "tarih" alanına göre azalan (yeniden eskiye) sırala
        db.collection("incidents").order(by: "tarih", descending: true).addSnapshotListener { (querySnapshot, error) in
            guard let documents = querySnapshot?.documents else {
                print("Veri yok veya hata: \(error?.localizedDescription ?? "Bilinmiyor")")
                return
            }
            
            // Gelen verileri bizim "Incident" formatımıza çevirip listeye atıyoruz
            self.incidents = documents.compactMap { queryDocumentSnapshot -> Incident? in
                let data = queryDocumentSnapshot.data()
                let id = queryDocumentSnapshot.documentID
                let baslik = data["baslik"] as? String ?? ""
                let aciklama = data["aciklama"] as? String ?? ""
                let tur = data["tur"] as? String ?? "Diğer"
                let durum = data["durum"] as? String ?? "Açık"
                let kullanici_id = data["kullanici_id"] as? String ?? ""
                
                // Tarih işlemleri (Timestamp -> Date)
                let timestamp = data["tarih"] as? Timestamp
                let tarih = timestamp?.dateValue() ?? Date()
                
                return Incident(id: id, baslik: baslik, aciklama: aciklama, tur: tur, durum: durum, tarih: tarih, kullanici_id: kullanici_id)
            }
        }
    }
    
    // Türüne göre uygun ikon seçme yardımcısı
    func getIconName(for type: String) -> String {
        switch type {
        case "Sağlık": return "cross.case.fill"
        case "Güvenlik": return "shield.fill"
        case "Çevre": return "tree.fill"
        case "Teknik Arıza": return "wrench.and.screwdriver.fill"
        case "Kayıp-Buluntu": return "magnifyingglass"
        default: return "exclamationmark.circle"
        }
    }
    
    // Duruma göre renk seçme yardımcısı
    func getColor(for status: String) -> String {
        switch status {
        case "Açık": return "red"
        case "İnceleniyor": return "orange"
        case "Çözüldü": return "green"
        default: return "gray"
        }
    }
}
