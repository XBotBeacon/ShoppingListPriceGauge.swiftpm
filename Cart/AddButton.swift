import Foundation
import SwiftUI

// AddButton struct used to add items to cart for further use.
struct AddButton: View {
    
    // Individual item with all contents ie: avocado
    var item: FoodItem
    
    // Check ShoppingCart for documentation
    @ObservedObject var shoppingCartO: ShoppingCart
    
    // Stores whether the added to cart popover can show
    @State var showingPopover = false
    
    // Var to determine if if struct is being called in display or shopping cart to determine if popover should show.
    var location: Location
    
    
    // Shows a + button. Upon click it adds item to cart array or increments item's quantity by one in cart array. Responsible for added to cart popover.
    var body: some View {
        Button("+") {
            add(item, shoppingCartO)
            
            // If location is in display, then popover is allowed to present.
            if location == .display {
                showingPopover = true
            }
        }
        // Popover that displays item added to cart.
        .popover(isPresented: $showingPopover) {
            
            // Text for popover that displays item name and its quantity.
            Text(
                "\(item.name) added to cart (\(shoppingCartO.shoppingCart[positionInList(item, shoppingCartO)].quantity))"
            )
                .font(.footnote)
                .presentationCompactAdaptation(.none)
                .padding([.leading, .trailing], 6)
        }
        
        
    }
}

// Function that finds item in the array of shoppingCart and either increments or appends item to the array depending if item is found in array.
func add(_ checkItem: FoodItem, _ shoppingCartO: ShoppingCart) {
    var itemFound = false
    
    for i in shoppingCartO.shoppingCart.indices {
        if  checkItem.name == shoppingCartO.shoppingCart[i].name {
            
            // Increments the already existing item in list's quantity by one.
            shoppingCartO.shoppingCart[i].quantity += 1
            
            // To be used in if condition below so that it won't run if checkItem is found in shoppingCartO
            itemFound = true
            
        }
    }
    if itemFound == false {
        // Updates shoppingCartO to add a new item selected by user to shoppingCartO and increments quantity from 0 -> 1
        shoppingCartO.shoppingCart.append(checkItem)
        shoppingCartO.shoppingCart[shoppingCartO.shoppingCart.endIndex - 1].quantity += 1
 
    }
}

// Finds item's position in the array of shoppingCartO.shoppingCart
func positionInList(_ item: FoodItem, _ shoppingCartO: ShoppingCart) -> Int {
    for i in shoppingCartO.shoppingCart.indices {
        if item.name == shoppingCartO.shoppingCart[i].name {
            // Returns the index of where item is in array
            return i
        }
    }
    // Func will only be called if item is already known to be in the array of shoppingCartO.shoppingCart, so this will never be used. Simply here to provide global return.
    return -1
}

// Enum to input into AddButton. Used to determine location of where add button is called (either in Display or CartView.
enum Location: String {
    case display
    case cart
}



#Preview {
    let test = ModelData(file: "bread.json").items[0]
    let cart = ShoppingCart()
    
    AddButton(item: test, shoppingCartO: cart, location: .display)
    Text(test.name)
    NavigationStack {
        NavigationLink("Cart") {
            CartView(shoppingCartO: cart)
        }
    }
}
