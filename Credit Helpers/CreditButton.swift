import SwiftUI

struct CreditButton: View {
    var body: some View {
        // Navigation used to direct reader to the credits for the image used in the app. More specifically, the logos.
        NavigationLink("image credits") {
            CreditView()
        }
        .font(.caption).fontWeight(.ultraLight)
        
    }
}

#Preview {
    CreditButton()
}
