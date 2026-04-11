import Foundation
import SwiftUI

// Func that takes totals the price of all items in the shoppingCartO.shoppingCart array for each store while multiplying each item's price by its quantity accordingly. Returns array.

func PriceAdd(_ shoppingCartO: ShoppingCart) -> [Float] {
    var walmartTotal: Float = 0
    var targetTotal: Float = 0
    var smithsTotal: Float = 0
    var albertsonsTotal: Float = 0
    
    for item in shoppingCartO.shoppingCart {
        walmartTotal += Float(item.walmart) * Float(item.quantity)
        targetTotal += Float(item.target) * Float(item.quantity)
        smithsTotal += Float(item.smiths) * Float(item.quantity)
        albertsonsTotal += Float(item.albertsons) * Float(item.quantity)
    }
    
    walmartTotal = FloatRound(walmartTotal)
    targetTotal = FloatRound(targetTotal)
    smithsTotal = FloatRound(smithsTotal)
    albertsonsTotal = FloatRound(albertsonsTotal)
    
    // Returns an array of the totals for each store respectively. 
    return [walmartTotal, targetTotal, smithsTotal, albertsonsTotal]
}
