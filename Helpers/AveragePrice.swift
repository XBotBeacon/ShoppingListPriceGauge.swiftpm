import SwiftUI

// Used to take in the prcies of all stores and then averages them to the nearest hundreth for display.
func AveragePrice(_ item: FoodItem) -> Float {
    
    let walmartPrice = item.walmart
    let targetPrice = item.target
    let smithsPrice = item.smiths
    let albertsonsPrice = item.albertsons
    
    let average = (walmartPrice + targetPrice + smithsPrice + albertsonsPrice) / 4
    
    return round(average * 100) / 100
}
