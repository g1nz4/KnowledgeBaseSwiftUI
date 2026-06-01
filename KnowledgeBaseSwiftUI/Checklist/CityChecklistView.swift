import SwiftUI

/// Экран чек‑листа по конкретному городу.
struct CityChecklistView: View {
   
    // Город, для которого строится чек‑лист
    let post: Post
    
    // Список интересных мест для этого города
    let sights: [Sight]
    
    @ObservedObject var store: ChecklistStore
    
    // Прогресс посещения достопримечательностей города (0...1)
    private var progress: Double {
        guard !sights.isEmpty else { return 0 }
        let visitedCount = store.visitedCount(for: post.id, sights: sights)
        return Double(visitedCount) / Double(sights.count)
    }
    
    var body: some View {
        VStack(spacing: 20) {
            // Круговой прогресс вокруг фото
            ProgressRingView(
                progress: progress,
                image: post.image,
                size: 160
            )
            .padding(.top)
            
            // Текстовый вывод прогресса
            Text("Посещено \(store.visitedCount(for: post.id, sights: sights)) из \(sights.count)")
                .font(.headline)
            
            List {
                Section("Что посетить") {
                    ForEach(sights) { sight in
                        HStack {
                            Image(systemName: store.isVisited(postId: post.id, sight: sight)
                                  ? "checkmark.circle.fill" : "circle")
                            .foregroundColor(store.isVisited(postId: post.id, sight: sight) ? .green : .gray)
                            
                            Text(sight.name)
                        }
                        // чтобы тапы ловились по всей строке
                        .contentShape(Rectangle())
                        .onTapGesture {
                            store.toggle(postId: post.id, sight: sight)
                        }
                    }
                }
                
                // Секция с переходом к подробной информации о городе
                Section {
                    NavigationLink {
                        InfoDetails(post: post)
                    } label: { Text("Подробнее о городе") }
                }
            }
        }
        .navigationTitle(post.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationView {
        CityChecklistView(
            post: Post.posts[5],
            sights: [
                Sight(name: "Главный собор"),
                Sight(name: "Набережная"),
                Sight(name: "Музей")
            ],
            store: ChecklistStore()
        )
    }
}
