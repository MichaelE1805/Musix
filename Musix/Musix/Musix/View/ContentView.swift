import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            VStack() {   // no extra spacing, keeps cross layout
                HStack() {
                    NavigationLink(destination: CollectionView()) {
                        VStack {
                            Image(systemName: "music.note.list")
                                .font(.system(size: 50))
                            Text("Collection")
                                .font(.caption)
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .foregroundColor(.white)
                        .background(Color("BackgroundColour").ignoresSafeArea())
                    }
                    
                    NavigationLink(destination: DiscussionPage()) {
                        VStack {
                            Image(systemName: "bubble.left.and.bubble.right.fill")
                                .font(.system(size: 50))
                            Text("Discussion")
                                .font(.caption)
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .foregroundColor(.white)
                        .background(Color("BackgroundColour").ignoresSafeArea())
                    }
                }
                
                HStack() {
                    NavigationLink(destination: SettingsView()) {
                        VStack {
                            Image(systemName: "gearshape.fill")
                                .font(.system(size: 50))
                            Text("Settings")
                                .font(.caption)
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .foregroundColor(.white)
                        .background(Color("BackgroundColour").ignoresSafeArea())
                    }
                    
                    NavigationLink(destination: RecommendationView()) {
                        VStack {
                            Image(systemName: "star.fill")
                                .font(.system(size: 50))
                            Text("Recommendation")
                                .font(.caption)
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .foregroundColor(.white)
                        .background(Color("BackgroundColour").ignoresSafeArea())
                    }
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.black)
        }
    }
}

#Preview {
    ContentView()
}

