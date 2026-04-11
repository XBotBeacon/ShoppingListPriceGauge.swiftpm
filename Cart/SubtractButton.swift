import SwiftUI

// Either removes item or reducts 1 from quantity depending on the item's quantity.
struct SubtractButton: View {
    // Individual item with all contents ie: avocado
    var item: FoodItem
    // Check ShoppingCart for documentation
    @ObservedObject var shoppingCartO: ShoppingCart
    
    var body: some View {
        
        Button("-") {
            // You can't have a negative quantity, so if an item is called to decrement and its quantity is <= 0, it deletes it from array.
            if item.quantity >= 1 {
                subtract(item, shoppingCartO)
            }
            // Note: If item is 0, the quantity does not change. It stays that way. Take mention of that. To remove, you have to click remove button.
        }
    }
}

// Subtract function used to iterate through shopping Cart. Removes 1 from quantity of certain item when called.
func subtract(_ checkItem: FoodItem, _ shoppingCartO: ShoppingCart) {
    for i in shoppingCartO.shoppingCart.indices {
        if checkItem.name == shoppingCartO.shoppingCart[i].name {
            // Updates shoppingCartsO' quantity for a specific item, checkItem
            shoppingCartO.shoppingCart[i].quantity -= 1
        }
    }
}
#Preview {
    let cart = ShoppingCart()
    SubtractButton(item: ModelData(file: "bread.json").items[0], shoppingCartO: cart)
    
    NavigationStack {
        NavigationLink("Cart") {
            CartView(shoppingCartO: cart)
        }
    }
}
