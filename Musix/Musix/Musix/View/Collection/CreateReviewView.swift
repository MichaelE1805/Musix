import SwiftUI

struct CreateReviewView: View {
    @Binding var album: Album
    @ObservedObject var collection: Collection
    
    @State private var listenDate = Date()
    @State private var rating = 3
    @State private var reviewText = ""
    
    var body: some View {
        NavigationView {
            Form {
                // Album Info
                VStack(alignment: .center, spacing: 10) {
                    Image(album.imageName)
                        .resizable()
                        .scaledToFit()
                        .frame(height: 150)
                        .cornerRadius(12)
                    
                    Text(album.name)
                        .font(.headline)
                        .foregroundColor(.primary)
                }
                .frame(maxWidth: .infinity)
                
                // Date listened
                DatePicker("Listened on", selection: $listenDate, displayedComponents: .date)
                
                // Rating
                Picker("Rating", selection: $rating) {
                    ForEach(1..<6) { star in
                        Text("\(star) ★").tag(star)
                    }
                }
                
                // Review text
                Section(header: Text("Review")) {
                    TextEditor(text: $reviewText)
                        .frame(height: 120)
                }
                
                // Submit button
                Button("Submit Review") {
                    let newReview = Review(date: listenDate, rating: rating, text: reviewText)
                    album.reviews.append(newReview)
                    
                    reviewText = ""
                }
                .disabled(reviewText.isEmpty)
            }
            .navigationTitle("Review")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}
