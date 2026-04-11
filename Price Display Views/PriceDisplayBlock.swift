import SwiftUI

// Displays item prices, items, and images
struct PriceDisplayBlock: View {
    // StoreData from model data
    var stores: Stores
    // Array of all items in the shopping cart
    @ObservedObject var shoppingCartO: ShoppingCart
    
    var body: some View {
        
        VStack {
            // HStack that contains all of the store logo images.
            HStack {
                
                Spacer()
                
                CircleImage(image: stores.walmartImage)
                .frame(maxWidth: 50)
                CircleImage(image: stores.targetImage)
                    .frame(maxWidth: 50)
                CircleImage(image: stores.smithsImage)
                    .frame(maxWidth: 50)
                CircleImage(image: stores.albertsonsImage)
                    .frame(maxWidth: 50)
                
            }
            .padding(10)
            
            // Iterates through array shopping cart, displays the name of each item and the price of item for all stores according to quantity.
            ForEach(shoppingCartO.shoppingCart) { item in
                HStack {
                    // All of these take the item's price for store and multiply it by quantity.
                    let walmartPrice = item.walmart * Float(item.quantity)
                    let targetPrice = item.target * Float(item.quantity)
                    let smithsPrice = item.smiths * Float(item.quantity)
                    let albertsonsPrice = item.albertsons * Float(item.quantity)
                    
                    // Calls PriceColors and stores it into variable to be used later.
                    let priceColors = PriceColors(walmartPrice, targetPrice, smithsPrice, albertsonsPrice)
                    
                    // Shows name and quantity of item
                    VStack {
                        Text(item.name)
                            .multilineTextAlignment(.center)
                            //.border(.black)
                            .padding([.trailing, .leading], 4)
                            .truncationMode(.middle)
                            
                        Text("Quantity: " + String(item.quantity))
                            .font(.footnote.weight(.ultraLight))
                    }
                    .frame(maxWidth: 140, maxHeight: .infinity)
                    
                    Divider()
                    Spacer()
                        
                    // Shows price, according to quanttiy, and color set by the PriceColors function
                    HStack {
                        PriceText(text: String(FloatRound(walmartPrice)))
                            .foregroundStyle(priceColors[0]).brightness(0.35)
                        PriceText(text: String(FloatRound(targetPrice)))
                            .foregroundStyle(priceColors[1]).brightness(0.35)
                        PriceText(text: String(FloatRound(smithsPrice)))
                            .foregroundStyle(priceColors[2]).brightness(0.35)
                        PriceText(text: String(FloatRound(albertsonsPrice)))
                            .foregroundStyle(priceColors[3]).brightness(0.35)
                    }
                    //.border(.black)
                    
                    
                }
                //.border(.black)
                .scaledToFit()
            }
            .padding([.top, .leading, .bottom, .trailing], 8)
        }
        
    }
}

#Preview {
    PriceDisplayBlock(stores: StoreData().stores[0], shoppingCartO: ShoppingCart())
}
