import SwiftUI
import MapKit

/// Экран с интерактивной картой маршрута Золотого кольца.
struct GoldenRingMapView: View {

    @StateObject private var checklistStore = ChecklistStore()
    
    // Текущий выбранный город
    @State private var selectedPost: Post?
    
    // Показывать ли экран чек‑листа по выбранному городу
    @State private var showChecklist = false
    
    // Включён ли режим автопросмотра маршрута
    @State private var isPlayingRoute = false
    
    // Индекс текущего города в режиме автопросмотра
    @State private var currentRouteIndex = 0
    
    // Флаг для анимированного появления пинов
    @State private var showPins = false
    
    // Положение камеры карты
    @State private var camera: MapCameraPosition = .region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 56.9, longitude: 39.5),
            span: MKCoordinateSpan(latitudeDelta: 2.5, longitudeDelta: 2.5)
        )
    )
    // Состояние для таймера
    @State private var routeTimer: Timer?
    
    private let routeOrder: [Int] = [1, 2, 3, 9, 4, 5, 6, 7, 8]
    
    private var orderedPosts: [Post] {
        routeOrder.compactMap { id in
            Post.posts.first(where: { $0.id == id })
        }
    }
    
    var body: some View {
        ZStack(alignment: .topTrailing) {
            Map(position: $camera) {
                // Замкнутая линия маршрута в нужном порядке
                let coords: [CLLocationCoordinate2D] = {
                    var array = orderedPosts.map { $0.coordinate }
                    if let first = array.first { array.append(first) } // замыкаем кольцо
                    return array
                }()

                MapPolyline(coordinates: coords).stroke(.yellow, lineWidth: 4)
                
                // Фото‑пины для каждого города
                ForEach(Post.posts) { post in
                    
                    let sights = SightsProvider.sights(for: post)
                    let isCompleted = checklistStore.isPostCompleted(post, sights: sights)
                   
                    Annotation(post.title, coordinate: post.coordinate) {
                        PhotoPinButton(
                            post: post,
                            isSelected: post.id == selectedPost?.id,
                            showPins: showPins,
                            isCompleted: isCompleted
                        ) {
                            handleTap(on: post)
                        }
                    }
                }
            }
            .ignoresSafeArea(edges: .bottom)
            .onAppear {
                // Плавное появление пинов при первом показе карты
                withAnimation(.spring().delay(0.2)) {
                    showPins = true
                }
            }
            
            // Панель управления справа сверху
            VStack(alignment: .trailing, spacing: 12) {
                // Кнопка включения / остановки автопросмотра маршрута
                Button(action: toggleRoutePlayback) {
                    Image(systemName: isPlayingRoute ? "pause.circle.fill" : "play.circle.fill")
                        .font(.title2)
                        .padding(8)
                        .background(.ultraThinMaterial, in: Circle())
                }
                
                // Кнопка сброса камеры к обзору всего маршрута
                Button(action: resetRegion) {
                    Image(systemName: "arrow.counterclockwise.circle.fill")
                        .font(.title2)
                        .padding(8)
                        .background(.ultraThinMaterial, in: Circle())
                }
            }
            .padding()
        }
        // По тапу на фото-пин города открыевается экран чек‑листа
        .sheet(isPresented: $showChecklist) {
            if let post = selectedPost {
                NavigationView {
                    CityChecklistView(
                        post: post,
                        sights: SightsProvider.sights(for: post),
                        store: checklistStore
                    )
                }
            }
        }
        .onDisappear {
            stopRouteTimer()
            isPlayingRoute = false
        }
    }
    
    // Обработка тапа по городу на карте
    //  - останавливаем автопросмотр,
    //  - анимированно перелетаем к городу,
    //  - по завершении анимации открываем чек‑лист.
    private func handleTap(on post: Post) {
        isPlayingRoute = false
        stopRouteTimer()
        focusOn(post)
        selectedPost = post
        
        let animationDuration = 1.0
        DispatchQueue.main.asyncAfter(deadline: .now() + animationDuration) {
            showChecklist = true
        }
    }
    
    // Анимированно перемещаем камеру и делаем зум к выбранному городу
    private func focusOn(_ post: Post) {
        withAnimation(.easeInOut(duration: 0.7)) {
            camera = .region(
                MKCoordinateRegion(
                    center: post.coordinate,
                    span: MKCoordinateSpan(latitudeDelta: 0.4, longitudeDelta: 0.4)
                )
            )
        }
    }
    
    // Возврат камеры к обзору всего маршрута
    private func resetRegion() {
        withAnimation(.spring(response: 0.6, dampingFraction: 0.7)) {
            camera = .region(
                MKCoordinateRegion(
                    center: CLLocationCoordinate2D(latitude: 56.9, longitude: 39.5),
                    span: MKCoordinateSpan(latitudeDelta: 2.5, longitudeDelta: 2.5)
                )
            )
        }
    }
    
    // Переключение режима автопросмотра маршрута
    private func toggleRoutePlayback() {
        isPlayingRoute.toggle()
        
        if isPlayingRoute {
            if selectedPost == nil {
                currentRouteIndex = 0
            }
            startRouteTimer()
        } else {
            stopRouteTimer()
        }
    }
    
    // Запустить таймер
    private func startRouteTimer() {
        stopRouteTimer()

        routeTimer = Timer.scheduledTimer(withTimeInterval: 2.0, repeats: true) { _ in
            playNextStep()
        }
    }

    // Остановить таймер
    private func stopRouteTimer() {
        routeTimer?.invalidate()
        routeTimer = nil
    }
    
    // Один шаг автопросмотра: переход к следующему городу
    private func playNextStep() {
        guard isPlayingRoute else { return }
        
        let posts = orderedPosts
        guard !posts.isEmpty else { return }
        
        let post = posts[currentRouteIndex % posts.count]
        selectedPost = post
        focusOn(post)
        currentRouteIndex += 1
    }
}

#Preview {
    NavigationView {
        GoldenRingMapView()
    }
}
