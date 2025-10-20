import SwiftUI
import Shared

struct PlaceRow: View {
    let place: Place

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(place.name)
                .font(.headline)
            Text(place.description_)
                .font(.subheadline)
        }
        .padding(.vertical, 6)
    }
}