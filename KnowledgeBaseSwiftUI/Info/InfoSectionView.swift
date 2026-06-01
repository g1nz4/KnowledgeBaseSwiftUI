import SwiftUI

/// Универсальный блок текста с заголовком и иконкой.
/// Используется на экране InfoDetails.
struct InfoSectionView: View {
    let title: String
    let systemImage: String
    let text: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 8) {
                Image(systemName: systemImage)
                    .foregroundColor(.accentColor)
                Text(title)
                    .font(.headline)
            }
            Text(text)
                .font(.subheadline)
                .foregroundColor(.primary)
        }
    }
}

#Preview {
    InfoSectionView(
        title: "Где поесть",
        systemImage: "fork.knife",
        text: "Пример текста о вкусных местах."
    )
    .padding()
}
