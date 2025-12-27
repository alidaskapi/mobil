import SwiftUI
import MapKit

struct MapView: View {
    @StateObject var viewModel = IncidentViewModel()
    @StateObject var locationManager = LocationManager()
    
    // Harita Kamerası
    @State private var cameraPosition: MapCameraPosition = .userLocation(fallback: .automatic)
    
    // Tıklanan pini tutmak için
    @State private var selectedIncident: Incident?

    var body: some View {
        NavigationStack {
            // HARİTA
            Map(position: $cameraPosition) {
                // Senin Konumun (Mavi Nokta)
                UserAnnotation()
                
                // --- İŞTE O FİLTRE BURADA ---
                // "Sadece konumu 0 olmayanları göster" diyoruz.
                // Telegram'dan konum attıysan artık 0 olmadığı için burada GÖRÜNECEK!
                ForEach(viewModel.incidents.filter { $0.latitude != 0.0 && $0.longitude != 0.0 }) { incident in
                    Annotation(incident.baslik, coordinate: incident.coordinate) {
                        // Pin Görünümü
                        VStack {
                            // TELEGRAM İSE UÇAK İKONU YAP
                            Image(systemName: incident.baslik == "Telegram İletisi" ? "paperplane.fill" : viewModel.getIconName(for: incident.tur))
                                .resizable()
                                .foregroundColor(.white)
                                .frame(width: 20, height: 20)
                                .padding(8)
                                .background(getColor(for: incident)) // Rengi aşağıdan alıyor
                                .clipShape(Circle())
                                .shadow(radius: 4)
                            
                            // Altındaki üçgen
                            Image(systemName: "triangle.fill")
                                .resizable()
                                .foregroundColor(getColor(for: incident))
                                .frame(width: 10, height: 10)
                                .rotationEffect(Angle(degrees: 180))
                                .offset(y: -5)
                        }
                        .onTapGesture {
                            selectedIncident = incident
                        }
                    }
                }
            }
            // Hibrit Mod (Uydu + İsimler)
            .mapStyle(.hybrid(elevation: .realistic))
            .mapControls {
                MapUserLocationButton()
                MapCompass()
                MapScaleView()
            }
            .navigationTitle("Kampüs Haritası")
            .sheet(item: $selectedIncident) { incident in
                IncidentDetailView(incident: incident)
            }
            .onAppear {
                viewModel.fetchData()
                locationManager.requestPermission()
            }
        }
    }
    
    // --- RENK SEÇİCİ GÜNCELLENDİ ---
    func getColor(for incident: Incident) -> Color {
        // EĞER TELEGRAM İSE MOR OLSUN
        if incident.baslik == "Telegram İletisi" {
            return .indigo
        }
        
        switch incident.tur {
        case "Sağlık": return .red
        case "Güvenlik": return .blue
        case "Çevre": return .green
        case "Teknik Arıza": return .orange
        case "Kayıp-Buluntu": return .purple
        default: return .gray
        }
    }
}

#Preview {
    MapView()
}
