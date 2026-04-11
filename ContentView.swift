import SwiftUI

// Main View to cycle between other views
struct ContentView: View {
    // Check ShoppingCart for documentation
    @StateObject var shoppingCartO = ShoppingCart()
    
    var body: some View {
        //MainPage(section: SectionData().sections)
        
        TabView {
            // Tab with all of the sections
            MainPage(section: SectionData().sections, shoppingCartO: shoppingCartO)
                .tabItem {
                    Label("Store Sections", systemImage: "house")
                }
            // Tab for the cart view
            CartView(shoppingCartO: shoppingCartO)
                .tabItem {
                    Label("Cart", systemImage: "cart")
                }
            // Tab for the price calculation
            PriceDisplay(stores: StoreData().stores[0], shoppingCartO: shoppingCartO)
                .tabItem {
                    Label("Price Calculator", systemImage: "dollarsign.circle")
                }
         }
    }
}
