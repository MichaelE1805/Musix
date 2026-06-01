//
//  AlbumDiscussionPage.swift
//  Musix
//
//  Created by Michael Elasi on 5/9/2025.
//

import SwiftUI

struct AlbumDiscussionPage: View {
    let album: Album
    @State private var comments: [String] = []
    @State private var newComment: String = ""
    
    var body: some View {
        ScrollView{
            VStack(alignment: .center, spacing: 20){
                
                //Heading
                Text("\(album.name) Discussion")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .padding(.bottom, 10)
                    .frame(maxWidth: .infinity, alignment: .center)
                
                //Album Details
                VStack(spacing: 10){
                    Image(album.imageName)
                        .resizable()
                        .scaledToFit()
                        .cornerRadius(20)
                        .frame(height: 200)
                    
                    Text(album.name)
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                    
                    Text(album.artistName)
                        .font(.headline)
                        .foregroundColor(.white.opacity(0.8))
                }
                .padding()
                .background(Color(.systemGray6).opacity(0.2))
                .cornerRadius(12)
                
                Divider().background(Color.white)
                
                //Comments Area
                VStack(alignment: .leading, spacing: 10){
                    Text("Comments")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                    
                    
                    
                    //New Comments
                    HStack{
                        TextField("Add a comment...", text: $newComment)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                        
                        Button(action: {
                            if !newComment.trimmingCharacters(in: .whitespaces).isEmpty{
                                comments.append(newComment)
                                newComment = ""
                            }
                        }) {
                            Image(systemName: "paperplane.fill")
                                .foregroundColor(.blue)
                        }
                    }
                    
                    //Viewing Comments
                    ForEach(comments, id: \.self){ comment in
                        Text(comment)
                            .padding()
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color(.systemGray6).opacity(0.15))
                            .cornerRadius(10)
                            .foregroundColor(.white)

                    }
                }
            }
            .padding()
        }
        .background(Color("BackgroundColour").ignoresSafeArea())
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    AlbumDiscussionPage(album: Album(id: 1, name: "Test Album", imageName: "testImage", artistName: "Test Artist"))
}
