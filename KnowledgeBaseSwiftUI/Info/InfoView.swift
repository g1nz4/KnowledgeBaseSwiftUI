import SwiftUI

/// Экран со списком городов Золотого кольца.
struct InfoView: View {
    // Показывать ли заголовок навигации
    let titleOn: Bool
    
    // Высота строки списка (меняется на экране настроек)
    let rowHeight: Double
    
    var body: some View {
        NavigationView {
            List {
                // Секция со списком городов
                Section {
                    ForEach(Post.posts) { post in
                        // Переход на подробное описание города
                        NavigationLink {
                            InfoDetails(post: post)
                        } label: {
                            // Кастомная строка списка
                            InfoRow(post: post, rowHeight: rowHeight)
                            // внутренний паддинг «карточки»
                            .padding()
                            .background(
                                RoundedRectangle(cornerRadius: 16)
                                    .fill(Color(.secondarySystemBackground))
                                )
                        }
                        // убирать системную линию
                        .listRowSeparator(.hidden)
                        // фон строки прозрачный
                        .listRowBackground(Color.clear)
                        .padding(.horizontal, 8)
                    }
                } header: {
                    // Заголовок с общим описанием маршрута
                    InfoHeaderView()
                }
            }
            .listStyle(.grouped)
            .scrollContentBackground(.hidden)
            // Заголовок зависит от выбранной пользователем настройки 
            .navigationTitle(titleOn ? "Золотое кольцо" : "")
        }
    }
}

#Preview {
    InfoView(titleOn: true, rowHeight: 80.0)
}
