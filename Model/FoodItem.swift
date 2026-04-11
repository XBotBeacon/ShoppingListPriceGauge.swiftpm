import Foundation
import SwiftUI

// General Structure used to convert JSON data into a clean array with these parameters. Used for the items 'purchased'.
struct FoodItem: Hashable, Codable, Identifiable {
    var id: Int
    var name: String
    var unit: String
    var walmart: Float
    var target: Float
    var smiths: Float
    var albertsons: Float
    var quantity: Int8
}
