import Foundation

// Class used to read information needed for stores ie: names and images
class StoreData {
    var stores: [Stores] = load("StoresInfo.json")
}

// Class used to read section information. ie: Vegetables and Fruit. Information like their names and what file matches it.
class SectionData {
    var sections: [Sections] =
    load("sections.json")
}

// This is the main JSON file reader class. It is designed to read any amount of files via input. File, String, is imputed to parameter. Loads file into items variable as an Array of ShoppingList.
class ModelData {
    var file: String
    var items: [FoodItem]
    
    init(file: String) {
        self.file = file
        self.items = load(file)
    }
}

// Load Function taken from Landmarks project in the swift app developer tutorials by Apple. Thank you.

func load<T: Decodable>(_ filename: String) -> T {
    let data: Data

    guard let file = Bundle.main.url(forResource: filename, withExtension: nil)
    else {
        fatalError("Couldn't find \(filename) in main bundle.")
    }

    do {
        data = try Data(contentsOf: file)
    } catch {
        fatalError("Couldn't load \(filename) from main bundle:\n\(error)")
    }

    do {
        let decoder = JSONDecoder()
        return try decoder.decode(T.self, from: data)
    } catch {
        fatalError("Couldn't parse \(filename) as \(T.self):\n\(error)")
    }
}
