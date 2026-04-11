import SwiftUI

struct CreditView: View {
    
    // Stores is the class of StoreData which has all the information about the stores. Their logos and names.
    var stores = StoreData().stores[0]
    
    // Displays the image used in app and the proper citation for that image including link to where image was 'found'. 
    var body: some View {
        VStack {
            HStack {
                Text("Image Credits")
                    .padding(15)
                    .font(.headline)
                Spacer()
            }
            Divider()
            // Walmart Logo
            HStack {
                CircleImage(image: stores.walmartImage)
                    .frame(maxWidth: 70)
                    .padding(8)
                Divider()
                CreditText(text: "Image Credit: 'Walmart Spark', walmart.com/brand/trademarks, Accessed 2 Feb. 2025.")
            }
            // Target Logo
            HStack {
                CircleImage(image: stores.targetImage)
                    .frame(maxWidth: 71)
                    .padding(8)
                Divider()
                CreditText(text: "Image Credit: 'The Bullseye', corporate.target.com, Accessed 2 Feb. 2025." )
            }
            // Smiths Logo
            HStack {
                CircleImage(image: stores.smithsImage)
                    .frame(maxWidth: 79)
                    .padding(8)
                Divider()
                CreditText(text: "Image Credit: 'Smiths Food and Drug Brand Logo', https://www.smithsfoodanddrug.com/i/terms, Accessed 2 Feb. 2025.")
            }
            // Albertsons Logo
            HStack {
                CircleImage(image: stores.albertsonsImage)
                    .frame(maxWidth: 80)
                    .padding(8)
                Divider()
                CreditText(text: "Image Credit: 'Albertsons Brand Logo', albertsonscompanies.com/newsroom/Media-Assets, Accessed 2 Feb. 2025.")
            }
        }
    }
}

#Preview {
    CreditView()
}
