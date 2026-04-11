import SwiftUI

// Finds the lowest and highest number out of the totals from the stores. Sets the lowest price to a color of red and highest price to a color of green. Returns array of colors.
func PriceColors(_ walmartPrice: Float, _ targetPrice: Float, _ smithsPrice: Float, _ albertsonsPrice: Float) -> [Color] {
    
    var walmartColor: Color = .black
    var smithsColor: Color = .black
    var targetColor: Color = .black
    var albertsonsColor: Color = .black
    
    let prices = [walmartPrice, targetPrice, smithsPrice, albertsonsPrice]
    
    var lowestPrice: Float = 100
    for price in prices {
        if price < lowestPrice {
            lowestPrice = price
        }
    }
    var highestPrice: Float = 0
    for price in prices {
        if price > highestPrice {
            highestPrice = price
        }
    }
    
    // Switch statement to find the lowest price and sets color accordingly
    switch lowestPrice {
    case walmartPrice:
        walmartColor = .green
        
    case targetPrice:
        targetColor = .green
        
    case smithsPrice:
        smithsColor = .green
        
    default:
        albertsonsColor = .green
        
    }
    
    // Switch statement to find the highest price and sets color accordingly
    switch highestPrice {
    case walmartPrice:
        walmartColor = .red
        
    case targetPrice:
        targetColor = .red
        
    case smithsPrice:
        smithsColor = .red
        
    default:
        albertsonsColor = .red
        
    }
    
    return [walmartColor, targetColor, smithsColor, albertsonsColor]
}
