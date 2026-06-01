import SwiftUI

struct AlbumDetailView: View {
    @Binding var album: Album
    @ObservedObject var collection: Collection
    @State private var showReviewForm = false

    var body: some View {
        ZStack{
            Color("BackgroundColour")
                .ignoresSafeArea()
            VStack {
                Image(album.imageName)
                    .resizable()
                    .scaledToFit()
                    .cornerRadius(20)
                    .frame(height: 250)
                
                Text(album.name)
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                
                Text(album.artistName)
                    .font(.title2)
                    .foregroundColor(.white)
                
                HStack(spacing: 40) {
                    // Review Button
                    Button {
                        showReviewForm.toggle()
                    } label: {
                        Image(systemName: "pencil")
                            .foregroundColor(.white)
                            .font(.title)
                    }
                    
                    // Favorite Button
                    Button {
                        album.isFavorite.toggle()
                    } label: {
                        Image(systemName: album.isFavorite ? "heart.fill" : "heart")
                            .foregroundColor(.red)
                            .font(.title)
                    }
                    
                    // Remove Button
                    Button {
                        collection.remove(album: album)
                    } label: {
                        Image(systemName: "trash")
                            .foregroundColor(.white)
                            .font(.title)
                    }
                }
                .padding(.top, 20)
                
                
                    if !album.reviews.isEmpty {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Reviews")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity, alignment: .center)

                            ForEach(album.reviews) { review in
                                VStack(alignment: .leading, spacing: 5) {
                                    Text("\(review.rating) ★")
                                        .foregroundColor(.yellow)
                                        .font(.headline)

                                    Text(review.text)
                                        .foregroundColor(.white)

                                    Text(review.date, style: .date)
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                }
                                .padding()
                                .background(Color.black.opacity(0.3))
                                .cornerRadius(10)
                            }
                        }
                        .padding(.top, 30)
                    }
                
            }
            .padding()
            .navigationBarTitleDisplayMode(.inline)
        }
        // Sheet for review form
        .sheet(isPresented: $showReviewForm) {
            CreateReviewView(album: $album, collection: collection)
        }
    }
}
