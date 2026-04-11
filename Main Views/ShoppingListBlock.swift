import SwiftUI

// Struct that shows the individual item in the cart. So the name and quantity of an item as well as the add button. Used in Display
struct ShoppingListBlock: View {
    // Individual item with all contents ie: avocado
    var item: FoodItem
    // Check ShoppingCart for documentation
    @ObservedObject var shoppingCartO: ShoppingCart
    var body: some View {
        HStack {
            // Displays the name for a certain product and what unit it comes in. Ie: Apple, and one apple.
            VStack {
                // Displays the Item name ie: Gala Apple, Pineapple
                Text(item.name)
                    .font(.body)
                    
                // Displays the item quantity. Ie: per gallon.
                Text(item.unit)
                    .font(.footnote.weight(.ultraLight))
                
            }
            .padding([.top, .leading, .bottom, .trailing], 5.0)
            //.border(.black)
            
            Spacer()
            
            // Displays the add button to increment or append shoppingCart accordingly.
            AddButton(item: item, shoppingCartO: shoppingCartO, location: .display)
                .padding(15)
        }
        //.border(.black)
        
    }
}


#Preview {
    let test = ModelData(file: "fruit.json").items
    ShoppingListBlock(item: test[0], shoppingCartO: ShoppingCart())
}

