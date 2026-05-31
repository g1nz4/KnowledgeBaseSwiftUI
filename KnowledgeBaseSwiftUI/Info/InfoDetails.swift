import SwiftUI

/// Экран с подробной информацией по выбранному городу:
/// описание, советы по шопингу, еде, жилью и транспорту.
struct InfoDetails: View {
    
    // Город, информацию о котором отображается
    var post: Post
    
    var body: some View {
       
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Большое фото города
                post.image
                    .resizable()
                    .scaledToFit()
                    .shadow(radius: 12)
                    .cornerRadius(30)
                VStack(alignment: .leading, spacing: 8) {
                    Text("О городе")
                        .font(.title2).bold()
                    Text(post.description)
                        .font(.subheadline)
                        .foregroundColor(.primary)
                }
                InfoSectionView(
                    title: "Что привезти",
                    systemImage: "gift.fill",
                    text: post.whatToBring
                )
                
                InfoSectionView(
                    title: "Где поесть",
                    systemImage: "fork.knife",
                    text: post.whereToEat
                )
                
                InfoSectionView(
                    title: "Где остановиться",
                    systemImage: "bed.double.fill",
                    text: post.whereToStay
                )
                
                InfoSectionView(
                    title: "Как добраться",
                    systemImage: "car.fill",
                    text: post.howToGet
                )
            }
            .padding()
        }
        .navigationTitle(post.title)
        .navigationBarTitleDisplayMode(.inline)
        .background(Color(.systemBackground))
    }
}

#Preview {
    InfoDetails(post: Post.posts[3])
}
