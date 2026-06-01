import Foundation
import SwiftUI

class Collection: ObservableObject {
    @Published var albums: [Album] = []
    
    private let filename = "AlbumData.json"
    
    init() {
        self.albums = Self.loadAlbums(from: filename)
    }
    
    // MARK: - Add album
    func add(album: Album) {
        albums.append(album)
        saveAlbums()
    }
    
    // MARK: - Remove album
    func remove(album: Album) {
            if let index = albums.firstIndex(where: { $0.id == album.id }) {
                albums.remove(at: index)
                saveAlbums()
            }
        }
    
    // MARK: - Toggle favorite
    func toggleFavorite(for album: Album) {
        if let index = albums.firstIndex(where: { $0.id == album.id }) {
            albums[index].isFavorite.toggle()
            saveAlbums()
        }
    }
    
    // MARK: - Save to Documents
    private func saveAlbums() {
        let url = Self.documentsDirectory.appendingPathComponent(filename)
        do {
            let data = try JSONEncoder().encode(albums)
            try data.write(to: url)
        } catch {
            print("Error saving albums: \(error)")
        }
    }
    
    // MARK: - Load albums
    static private func loadAlbums(from filename: String) -> [Album] {
        let url = documentsDirectory.appendingPathComponent(filename)
        
        // Try loading from Documents first
        if let data = try? Data(contentsOf: url),
           let albums = try? JSONDecoder().decode([Album].self, from: data) {
            return albums
        }
        
        // Fallback: load from bundle
        if let bundleURL = Bundle.main.url(forResource: filename.replacingOccurrences(of: ".json", with: ""), withExtension: "json"),
           let data = try? Data(contentsOf: bundleURL),
           let albums = try? JSONDecoder().decode([Album].self, from: data) {
            return albums
        }
        
        return []
    }
    
    // MARK: - Documents directory
    static private var documentsDirectory: URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
    }
}
