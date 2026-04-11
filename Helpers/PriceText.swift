import SwiftUI

// Struct used to give attributes to a given text. Specifically used for the text for Price display 
struct PriceText: View {
    var text: String
    var body: some View {
        Text(text)
            .font(.headline)
            .frame(maxWidth: 75)
    }
}

#Preview {
    PriceText(text: "hey guys")
}
