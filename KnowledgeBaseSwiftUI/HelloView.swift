import SwiftUI

struct HelloView: View {
    
    var body: some View {
        Text("Hello world!")
            .font(.largeTitle).fontWeight(.bold)
            .fontDesign(.rounded)
            .foregroundColor(.blue)
    }
}

#Preview {
    HelloView()
}
