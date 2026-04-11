import SwiftUI

// Displays all of the sections of a store. Ie: vegetables and meats.
struct MainPage: View {
    // All of the sections of a store and their names. Extracted from Json file
    var section: [Sections]
    
    // Check ShoppingCart for documentation
    @ObservedObject var shoppingCartO: ShoppingCart
    
    var body: some View {
        
        VStack {
            NavigationStack {
                List {
                    // Iterates through the sections from Section Array. Takes the name of each one and sets up a navagation to the Display structure. The file name that matches the section is put as a parameter to Display Structure. This displays a huge list of the products under that section.
                    ForEach(section, id: \.self) { item in
                        NavigationLink {
                            Display(shoppingCartO: shoppingCartO, fileName: item.fileName, sectionName: item.name)
                        } label: {
                            Text(item.name)
                                .font(.headline)
                                .padding(.vertical, 5.0)
                            
                        }
                        
                    }
                    // NavigationLink to image credits. Put in MainPage so the user can clearly see it.
                    CreditButton()
                }
                .navigationTitle("Shopping Sections")
            }
        }
    }
}

#Preview {
    MainPage(section: SectionData().sections, shoppingCartO: ShoppingCart())
}
