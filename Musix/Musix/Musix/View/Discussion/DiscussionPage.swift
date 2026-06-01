import SwiftUI

struct DiscussionPage: View {
    @StateObject private var collection = Collection()
    @State private var searchText = ""
    
    // MARK: - Filtered Albums
    private var filteredAlbums: [Album] {
        if searchText.isEmpty {
            return collection.albums
        } else {
            return collection.albums.filter {
                $0.name.localizedCaseInsensitiveContains(searchText) ||
                $0.artistName.localizedCaseInsensitiveContains(searchText)
            }
        }
    }
    
    var body: some View {
        NavigationView {
            VStack {
                // MARK: - Search Bar
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.gray)
                    
                    TextField("Search discussions...", text: $searchText)
                        .textFieldStyle(PlainTextFieldStyle())
                        .foregroundColor(.white)
                        .disableAutocorrection(true)
                }
                .padding(10)
                .background(Color(.systemGray6).opacity(0.2))
                .cornerRadius(10)
                .padding(.horizontal, 16)
                .padding(.top, -40)
                
                // MARK: - Album List
                ScrollView {
                    LazyVStack(spacing: 10) {
                        ForEach(filteredAlbums) { album in
                            NavigationLink(destination: AlbumDiscussionPage(album: album)) {
                                AlbumDiscussionView(album: album)
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                    }
                    .padding(.top, 34)
                    .padding(.horizontal, 16)
                    .padding(.vertical, -30)
                }
            }
            .background(Color("BackgroundColour").ignoresSafeArea())
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("Discussions")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                }
            }
        }
    }
}

struct AlbumDiscussionView: View {
    let album: Album

    var body: some View {
        HStack(spacing: 16) {
            Image(album.imageName)
                .resizable()
                .scaledToFill()
                .frame(width: 100, height: 100)
                .clipped()
                .cornerRadius(12)

            VStack(alignment: .leading, spacing: 8) {
                Text(album.name)
                    .font(.title)
                    .foregroundColor(.white)
                    .fontWeight(.bold)
                
                Text(album.artistName)
                    .font(.headline)
                    .foregroundColor(.gray)
            }
            Spacer()
        }
        .padding()
        .background(Color(.systemGray6).opacity(0.15))
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.3), radius: 5, x: 0, y: 2)
    }
}

#Preview {
    DiscussionPage()
}
