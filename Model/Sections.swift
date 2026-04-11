import Foundation
import SwiftUI

// Structure used for converting the different sections of items (ie: vegetables and fruits) into a readable array of this type.
struct Sections: Hashable, Codable, Identifiable {
    var id: Int8
    var name: String
    var fileName: String
}
