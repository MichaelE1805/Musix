import SwiftUI

struct AddAlbumView: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject var collection: Collection
    
    @State private var name = ""
    @State private var artist = ""
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Album Info")) {
                    TextField("Album Name", text: $name)
                    TextField("Artist Name", text: $artist)
                }
                
                Button("Add Album") {
                    let newAlbum = Album(
                        id: (collection.albums.last?.id ?? 0) + 1,
                        name: name,
                        imageName: name.lowercased().replacingOccurrences(of: " ", with: ""),
                        artistName: artist
                    )
                    collection.add(album: newAlbum)
                    dismiss()
                }
                .disabled(name.isEmpty || artist.isEmpty)
            }
            .navigationTitle("Add Album")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}
