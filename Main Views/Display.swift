import SwiftUI

// Shows all of the items in an specific section. Used in MainPage
struct Display: View {
    // Check ShoppingCart for documentation
    @ObservedObject var shoppingCartO: ShoppingCart
    // The parameter for the files to be used to display data
    var fileName: String
    // Contains the name of section displayed. Ie: Fruits.
    var sectionName: String
    // Matches the given file name to the actual file and makes an array via ModelData class.
    var items: [FoodItem] { return ModelData(file: fileName).items
    }
    
    var body: some View {

        List {
            // Iterates through items array and shows the ShoppingListBlock Structure with its parameters filled by corresponding information from prior json file (given by fileName)
            ForEach(items) {
                item in
                ShoppingListBlock(item: item, shoppingCartO: shoppingCartO)
            }
                        
        }
        .navigationTitle(Text("\(sectionName)"))
        // Shows cart button icon in display. Directs to CartView
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                NavigationLink {
                    CartView(shoppingCartO: shoppingCartO)
                } label: {
                    Image(systemName: "cart")
                }
            }
        }
    }
}

#Preview {
    Display(shoppingCartO: ShoppingCart(), fileName: "fruit.json", sectionName: "Fruits")
}
