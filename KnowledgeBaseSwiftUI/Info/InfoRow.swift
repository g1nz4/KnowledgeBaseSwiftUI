import SwiftUI

struct InfoRow: View {
    
    let post: Post
    
    var body: some View {
        HStack(spacing: 10) {
            post.image
                .resizable()
                .scaledToFill()
                .clipShape(Circle())
                .frame(width: 70, height: 70)
                .padding(.leading, 10)
            
            Text(post.title)
                .font(.system(size: 18))
                .fontWeight(.semibold)
                .foregroundColor(.primary)
            
            Spacer()
        }
    }
}

#Preview {
    InfoRow(post: Post.posts[1])
}
