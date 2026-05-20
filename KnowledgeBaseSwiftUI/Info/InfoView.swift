import SwiftUI

struct InfoView: View {
    
    var body: some View {
        NavigationView {
            List {
                Section {
                    ForEach(Post.posts) { post in
                        NavigationLink {
                            InfoDetails(post: post)
                        } label: {
                            InfoRow(post: post)
                        }
                    }
                } header: {
                    InfoHeaderView()
                }
            }
            .listStyle(.grouped)
        }
    }
}

#Preview {
    InfoView()
}
