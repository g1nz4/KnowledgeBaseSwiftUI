import SwiftUI

/// Текст для заголовка списка: название маршрута и краткое описание.
struct HeaderText {
    let title = "Золотое кольцо России"
    let description = "Туристический маршрут, проходящий по древним городам Северо-Восточной Руси, в которых сохранились уникальные памятники истории и культуры России, центрам народных ремёсел."
}

/// Заголовок секции на экране InfoView.
struct InfoHeaderView: View {
   
    let header = HeaderText()
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(header.title)
                .font(.title).bold()
                .foregroundColor(.primary)
            
            Text(header.description)
                .font(.subheadline).fontWeight(.semibold)
                .foregroundColor(.primary)
        }
        .padding(.vertical, 8)
    }
}

#Preview {
    InfoHeaderView()
}
