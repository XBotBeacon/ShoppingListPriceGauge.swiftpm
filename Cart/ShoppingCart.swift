import Foundation
import SwiftUI

// Used for the shoppingCartO variable. Used to be able to automatically update the CartView when the quantity changes of a certain in the cart. 
class ShoppingCart: ObservableObject {
    @Published var shoppingCart: [FoodItem] = []
}
