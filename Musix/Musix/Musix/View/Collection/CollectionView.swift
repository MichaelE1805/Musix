import SwiftUI

struct CollectionView: View {
    @StateObject private var collection = Collection()
    @State private var showAddAlbum = false
    @State private var searchText = ""
    
    private let columns = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16)
    ]
    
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
                    
                    TextField("Search albums...", text: $searchText)
                        .textFieldStyle(PlainTextFieldStyle())
                        .foregroundColor(.white)
                        .disableAutocorrection(true)
                }
                .padding(10)
                .background(Color(.systemGray6).opacity(0.2))
                .cornerRadius(10)
                .padding(.horizontal, 16)
                .padding(.top, 8)
                
                ScrollView {
                    VStack(alignment: .leading, spacing: 24) {
                        
                        // MARK: - Favorites Section
                        let favoriteAlbums = filteredAlbums.enumerated().compactMap { index, album in
                            album.isFavorite ? album : nil
                        }
                        
                        if !favoriteAlbums.isEmpty {
                            Text("Favorites")
                                .font(.title)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                                .padding(.horizontal, 16)
                            
                            LazyVGrid(columns: columns, spacing: 16) {
                                ForEach(favoriteAlbums) { album in
                                    if let index = collection.albums.firstIndex(where: { $0.id == album.id }) {
                                        NavigationLink(destination: AlbumDetailView(album: $collection.albums[index], collection: collection)) {
                                            AlbumCardView(album: album)
                                        }
                                    }
                                }
                            }
                            .padding(.horizontal, 16)
                        }
                        
                        // MARK: - All Albums Section
                        Text("All Albums")
                            .font(.title)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .padding(.horizontal, 16)
                        
                        LazyVGrid(columns: columns, spacing: 16) {
                            ForEach(filteredAlbums) { album in
                                if let index = collection.albums.firstIndex(where: { $0.id == album.id }) {
                                    NavigationLink(destination: AlbumDetailView(album: $collection.albums[index], collection: collection)) {
                                        AlbumCardView(album: album)
                                    }
                                }
                            }
                        }
                        .padding(.horizontal, 16)
                    }
                    .padding(.vertical, 16)
                }
            }
            .background(Color("BackgroundColour").ignoresSafeArea())
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("Collection")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showAddAlbum.toggle() }) {
                        Image(systemName: "plus")
                            .imageScale(.large)
                            .foregroundColor(.white)
                    }
                }
            }
            .sheet(isPresented: $showAddAlbum) {
                AddAlbumView(collection: collection)
            }
            .onAppear {
                if let docsPath = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first {
                    print("Documents directory: \(docsPath)")
                }
            }
        }
    }
}

// MARK: Album Card
struct AlbumCardView: View {
    let album: Album

    var body: some View {
        VStack {
            Image(album.imageName)
                .resizable()
                .scaledToFit()
                .cornerRadius(12)
                .frame(height: 150)

            Text(album.name)
                .font(.headline)
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .multilineTextAlignment(.center)
        }
        .padding()
        .background(Color(.systemGray6).opacity(0.15))
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.3), radius: 5, x: 0, y: 2)
    }
}

struct CollectionView_Previews: PreviewProvider {
    static var previews: some View {
        CollectionView()
    }
}
