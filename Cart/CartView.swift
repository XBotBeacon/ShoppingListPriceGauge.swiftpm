import SwiftUI

// Shows the entirety of the cart. Calls CartBlock.
struct CartView: View {
    // Check ShoppingCart for documentation
    @ObservedObject var shoppingCartO: ShoppingCart
    
    var body: some View {
        VStack {
            Text("Shopping Cart")
                .font(.headline)
                .padding(8)
            
            Divider()
                .padding(.bottom, 10)
            // Iterates through the array of shopping Cart. Takes each item in array and displays it as a CartBlock item. (Each individual section in cart view)
            ScrollView {
                
                // Iterates through cart array and displays all items in it by means of CartBlock.
                ForEach(shoppingCartO.shoppingCart) { item in
                    CartBlock(item: item, shoppingCartO: shoppingCartO)
                        .padding(9)
                    
                }
                
                Divider()
                    .padding(.top, 30)
                
                // Note for User discresion, just in case.
                Text("Note, the prices displayed are an averaged price between all four stores. They do not reflect the actual price of the item.")
                    .font(.footnote.weight(.ultraLight))
                    .multilineTextAlignment(.center)
                    .padding(8)
            }
        }
        
    }
}

#Preview {
    // I couldn't figure out a way to preview this file. So, to check, look at AppPreview or MainPage and add items.
    CartView(shoppingCartO: ShoppingCart())
}
