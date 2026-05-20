import SwiftUI

struct InfoDetails: View {
    
    var post: Post
    
    var body: some View {
       
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                post.image
                    .resizable()
                    .scaledToFit()
                    .padding(.bottom)
                    .shadow(radius: 12)
                    .cornerRadius(30)
                
                Text(post.description)
                    .font(.subheadline).fontWeight(.medium)
                    .foregroundColor(.primary)
            }
            .padding()
        }
        .navigationTitle(post.title)
        .background(Color(.systemBackground))
    }
}

#Preview {
    InfoDetails(post: Post.posts[3])
}
