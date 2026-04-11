import SwiftUI

// Struct that displays all the information about the prices for specific items selected by user via shoppingCartO.shoppingCart array.

struct PriceDisplay: View {
    // StoreData from model data
    var stores: Stores
    // Array of all items in the shopping cart
    @ObservedObject var shoppingCartO: ShoppingCart
    
    var body: some View {
        
        ScrollView {
            Text("Itemized Cart Total")
                .font(.headline)
            Divider()
                .padding(8)
            
            // Shows the item and the price with the images.
            PriceDisplayBlock(stores: stores, shoppingCartO: shoppingCartO)
                .padding(.bottom, 25)
            
            // Totals the prices of all items and puts them into an array called list (amazing naming I know).
            let list = PriceAdd(shoppingCartO)
            // Shows price colors for the item and sets its color accordingly.
            let priceColors = PriceColors(list[0], list[1], list[2], list[3])
            
            // Displays totals of items for all stores.
            HStack {
                Text("Totals: ")
                    .frame(maxWidth: 110)
                    .foregroundStyle(.black)
                    
                Spacer()
                HStack {
                    // Walmart total
                    Text(String(list[0]))
                        .frame(maxWidth: 75)
                        .foregroundStyle(priceColors[0])
                    // Target total
                    Text(String(list[1]))
                        .frame(maxWidth: 75)
                        .foregroundStyle(priceColors[1])
                    // Smithstotal
                    Text(String(list[2]))
                        .frame(maxWidth: 75)
                        .foregroundStyle(priceColors[2])
                    // Albertsons total
                    Text(String(list[3]))
                        .frame(maxWidth: 75)
                        .foregroundStyle(priceColors[3])
                }
                .padding(.vertical, 5)
                
            }
            .background(
                RoundedRectangle(cornerRadius: 10)
                    .foregroundStyle(.white)
                    .shadow(color: .black, radius: 1.5)
                            
            )
            
            Spacer()
            Divider()
                .padding(.top, 65)
            
            // Note for viewer discretion, just in case.
            Text("Note: these prices are reflective of online store prices before Trump's Tariffs. Prices fluxuate often, especially now. So please use caution and take this as a guide and not as a complete truth.")
                .multilineTextAlignment(.center)
                .font(.footnote).fontWeight(.ultraLight)
                .padding(10)
        }
    }
}

#Preview {
    PriceDisplay(stores: StoreData().stores[0], shoppingCartO: ShoppingCart())
}
