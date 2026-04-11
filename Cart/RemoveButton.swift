import SwiftUI

// Displays the 'remove' button used for removing a item from the shopping cart.
struct RemoveButton: View {
    
    // Individual item with all contents ie: avocado
    var item: FoodItem
    // Check ShoppingCart for documentation
    @ObservedObject var shoppingCartO: ShoppingCart
    // Var to allow popup to show up if the remove button is clicked. Stores whether it should be displayed or not.
    @State var popup = false
    
    var body: some View {
        
        Button("remove") {
            // Allows popup to show if button lcicked
            popup = true
            
        }
        .font(.subheadline).fontWeight(.ultraLight)
        
        // Popup inspiration and code taken from Daniel Budd's Create Button Pop up Alerts - 08 video on youtube. Thank you.
        // Popup presents a confirmation screen incase user accidentally clicked the remove button. Gives to options: cancel and remove.
        .alert(isPresented: $popup) {
            Alert(
                title: Text("Are you sure you want to delete \(item.name)?"),
                message: Text("\(item.name) will be removed from cart"),
                primaryButton: .destructive(Text("Remove")){
                    
                    // If button clicked, and confirmed to remove, then item is removed from cart array here.
                        remove(item, shoppingCartO)
                    
                    }, secondaryButton: .cancel()
                    
            )
        }
    }
}

// Function used to completely remove item from the cart. Iterates through shoppingCartO.shoppingcart and finds item. It then deletes at index which item was found.
func remove(_ item: FoodItem, _ shoppingCartO: ShoppingCart) {
    for i in shoppingCartO.shoppingCart.indices {
        if item.name == shoppingCartO.shoppingCart[i].name {
            // Removes item at found position in array.
            shoppingCartO.shoppingCart.remove(at: i)
            break
        }
    }
}
#Preview {
    let cart = ShoppingCart()
    RemoveButton(item: ModelData(file: "bread.json").items[0], shoppingCartO: cart)
}
