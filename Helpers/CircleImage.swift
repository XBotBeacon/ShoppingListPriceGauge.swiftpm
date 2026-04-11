import SwiftUI

// CircleImage inspiration from Landmarks project in swift app developer tutorials by Apple. Thank you.
struct CircleImage: View {
    var image: String
    
    var body: some View {
        Image(image)
            .resizable()
            .frame(width: 50, height: 50)
            .clipShape(Circle())
            .padding(.trailing, 3)
    }
}

#Preview {
    CircleImage(image: "walmart")
}
