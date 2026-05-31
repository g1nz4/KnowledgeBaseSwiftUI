import SwiftUI

/// Строка списка для отдельного города.
struct InfoRow: View {
    
    let post: Post
    let rowHeight: Double
    
    var body: some View {
        HStack(spacing: 10) {
            post.image
                .resizable()
                .scaledToFill()
                .clipShape(Circle())
                .frame(width: rowHeight * 0.7, height: rowHeight * 0.7)
                .padding(.leading, 10)
            
            Text(post.title)
                .font(.system(size: rowHeight * 0.25))
                .fontWeight(.semibold)
                .foregroundColor(.primary)
            
            Spacer()
        }
        .frame(height: rowHeight)
    }
}

#Preview {
    InfoRow(post: Post.posts[1], rowHeight: 80.0)
}
