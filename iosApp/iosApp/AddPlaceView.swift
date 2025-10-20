import SwiftUI
import Shared

struct AddPlaceView: View {
    @Environment(\.dismiss) var dismiss

    @State private var name: String = ""
    @State private var description: String = ""

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("New Place")
                .font(.title2)

            TextField("Name", text: $name)
                .textFieldStyle(.roundedBorder)

            TextField("Description", text: $description)
                .textFieldStyle(.roundedBorder)

            Spacer()

            Button("Save") {
                if !name.isEmpty && !description.isEmpty {
                    PlaceStore.shared.addPlace(name: name, description: description)
                    dismiss()
                }
            }
            .frame(maxWidth: .infinity)
            .buttonStyle(.borderedProminent)

            Button("Cancel") {
                dismiss()
            }
            .frame(maxWidth: .infinity)
        }
        .padding()
        .navigationTitle("Add Place")
    }
}