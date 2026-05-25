import SwiftUI

struct InfoView: View {
    
    let titleOn: Bool
    let rowHeight: Double
    
    var body: some View {
        NavigationView {
            List {
                Section {
                    ForEach(Post.posts) { post in
                        NavigationLink {
                            InfoDetails(post: post)
                        } label: {
                            InfoRow(post: post, rowHeight: rowHeight)
                        }
                    }
                } header: {
                    InfoHeaderView()
                }
            }
            .listStyle(.grouped)
            .navigationTitle(titleOn ? "Золотое кольцо" : "")
        }
    }
}

#Preview {
    InfoView(titleOn: true, rowHeight: 80.0)
}
