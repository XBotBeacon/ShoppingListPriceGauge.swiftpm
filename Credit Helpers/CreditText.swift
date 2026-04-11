import SwiftUI

struct CreditText: View {
    // Text to be transformed.
    var text: String
    
    // Sole use of changing the font of imputed text. Specifically for image credits.
    var body: some View {
        Text(text)
            .font(.caption).fontWeight(.ultraLight)
    }
}

#Preview {
    CreditText(text: "hey")
}
