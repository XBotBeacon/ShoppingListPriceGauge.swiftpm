import SwiftUI

// The individual item in the shopping cart / CartView
struct CartBlock: View {
    
    // Individual item with all contents ie: avocado
    var item: FoodItem
    // Check ShoppingCart for documentation
    @ObservedObject var shoppingCartO: ShoppingCart
    
    var body: some View {

        HStack {
            VStack {
                // Item name ie: Gala Apple
                Text(item.name)
                    .font(.body)
                    .foregroundStyle(.black)
                    .frame(maxWidth: 500)
                
                // Item unit ie: per gallon
                HStack {
                    Text(item.unit)
                        .font(.footnote.weight(.ultraLight))
                        .shadow(color: .black, radius: 0.2)
                        .frame(maxWidth: 500)
                }
            }
            .padding(15)
            
            
            Spacer()
            // Displays the averaged price of an item between all for stores.
            VStack {
                Text("$" + String(AveragePrice(item)))
                    .font(.footnote).fontWeight(.ultraLight)
                    .padding([.leading, .trailing], 8)
                    .frame(maxWidth: 100)
                Text("each")
                    .font(.footnote).fontWeight(.ultraLight)
                    .padding([.leading, .trailing], 8)
                    .frame(maxWidth: 100)
            }
            
            // Displays the add, subtract, remove and quantity features of the app.
            VStack {
                HStack {
                    SubtractButton(item: item, shoppingCartO: shoppingCartO)
                    
                    Text(String(item.quantity))
                        .font(.footnote.weight(.light))
                        .foregroundStyle(.black)
                    
                    AddButton(item: item, shoppingCartO: shoppingCartO, location: .cart)
                }
                .shadow(color: .black, radius: 5)
                
                RemoveButton(item: item, shoppingCartO: shoppingCartO)
                .font(.subheadline).fontWeight(.ultraLight)
            }
            .padding([.bottom, .top], 10)
            .padding(.trailing, 25)
            
        }
        //.border(.black)
        
        // Used to give the Cart seperation between items. White background with black surrounidng 'border'
        .background(
            RoundedRectangle(cornerRadius: 10)
                .foregroundStyle(.white)
                .shadow(color: .black, radius: 2)
                        
        )
        
        
    }
}

#Preview {
    let cart = ShoppingCart()
    CartBlock(item: ModelData(file: "bread.json").items[0], shoppingCartO: cart)
}
