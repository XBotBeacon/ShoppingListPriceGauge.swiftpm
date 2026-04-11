import Foundation
import SwiftUI

// Stucture used solely to convert store json file into an array of this type. Only used once. 
struct Stores: Hashable, Codable {
    var walmartName: String
    var walmartImage: String
    var targetName: String
    var targetImage: String
    var smithsName: String
    var smithsImage: String
    var albertsonsName: String
    var albertsonsImage: String
}
