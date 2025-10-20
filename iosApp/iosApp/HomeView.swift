import SwiftUI
import Shared

struct HomeView: View {
    @State private var places: [Place] = []
    @State private var showForm = false

    var body: some View {
        NavigationView {
            List(places, id: \.id) { place in
                PlaceRow(place: place)
            }
            .navigationTitle("Favorite Places")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showForm = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .onAppear {
                loadPlaces()
            }
            .sheet(isPresented: $showForm, onDismiss: loadPlaces) {
                AddPlaceView()
            }
        }
    }

    func loadPlaces() {
        places = PlaceStore.shared.getPlacesSnapshot() as? [Place] ?? []
    }
}

struct HomeView_Previews: PreviewProvider {
    static var previews: some View {
        HomeView()
    }
}