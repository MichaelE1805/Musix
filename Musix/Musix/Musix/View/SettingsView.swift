import SwiftUI

struct SettingsView: View {
    var body: some View {
        NavigationView {
            ZStack{
                Color("BackgroundColour")
                    .ignoresSafeArea()
                
                Form {
                    // Account Section
                    Section(header: Text("Account")
                        .foregroundColor(.white)) {
                        HStack {
                            Image(systemName: "person.circle.fill")
                                .foregroundColor(.blue)
                            Text("Profile")
                        }
                        
                        HStack {
                            Image(systemName: "envelope.fill")
                                .foregroundColor(.green)
                            Text("Email")
                        }
                        
                        HStack {
                            Image(systemName: "lock.fill")
                                .foregroundColor(.red)
                            Text("Password")
                        }
                    }
                    
                    // Preferences Section
                    Section(header: Text("Preferences")
                        .foregroundColor(.white)) {
                        Toggle(isOn: .constant(false)) {
                            HStack {
                                Image(systemName: "bell.fill")
                                    .foregroundColor(.orange)
                                Text("Notifications")
                            }
                        }
                    }
                }
                .scrollContentBackground(.hidden)
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("Settings")
                        .foregroundColor(.white)
                        .font(.headline)
                }
            }
        }
    }
}

#Preview {
    SettingsView()
}
