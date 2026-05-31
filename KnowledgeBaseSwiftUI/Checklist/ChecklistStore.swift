import SwiftUI
import Combine

/// Хранилище прогресса чек‑листов по городам.
/// Сохраняет данные в UserDefaults через @AppStorage.
final class ChecklistStore: ObservableObject {

    /// JSON-словарь: postId -> [названия посещённых мест]
    @AppStorage("visitedSightsStorage") private var visitedStorage: String = "{}"
    
    /// Распарсенные данные в памяти
    /// Ключ — id города (Post.id), значение — множество названий достопримечательностей.
    @Published private(set) var visited: [Int: Set<String>] = [:]
    
    init() {
        load()
    }
    
    // Проверить, отмечена ли достопримечательность как посещённая.
    func isVisited(postId: Int, sight: Sight) -> Bool {
        visited[postId]?.contains(sight.name) ?? false
    }
    
    // Переключить состояние достопримечательности (посещена / не посещена).
    func toggle(postId: Int, sight: Sight) {
        var set = visited[postId] ?? []
        if set.contains(sight.name) {
            set.remove(sight.name)
        } else {
            set.insert(sight.name)
        }
        visited[postId] = set
        save()
    }
    
    // Количество посещённых достопримечательностей для конкретного города.
    func visitedCount(for postId: Int, sights: [Sight]) -> Int {
        let set = visited[postId] ?? []
        return sights.filter { set.contains($0.name) }.count
    }
    
    // Загрузка словаря visited из JSON-строки в @AppStorage.
    private func load() {
        guard let data = visitedStorage.data(using: .utf8) else {
            visited = [:]
            return
        }
        do {
            let decoded = try JSONDecoder().decode([Int: [String]].self, from: data)
            visited = decoded.mapValues { Set($0) }
        } catch {
            // В случае ошибки начинаем с пустого словаря
            visited = [:]
        }
    }
    
    // Сохранение словаря visited в JSON-строку в @AppStorage.
    private func save() {
        let dict = visited.mapValues { Array($0) }
        do {
            let data = try JSONEncoder().encode(dict)
            visitedStorage = String(data: data, encoding: .utf8) ?? "{}"
        } catch {
            //error.localizedDescription
        }
    }
}

extension ChecklistStore {
    // Проверяет все ли пункты чек-листа города отмечены как посещённые
    func isPostCompleted(_ post: Post, sights: [Sight]) -> Bool {
        guard !sights.isEmpty else { return false }
        return visitedCount(for: post.id, sights: sights) == sights.count
    }
}
