//
//  JsonBundle.swift
//  Musix
//
//  Created by Michael Elasi on 4/9/2025.
//

//import Foundation
//
//extension Bundle {
//    func decode<T: Decodable>(filename: String, as type: T.Type) -> T {
//        // 1. Locate the file
//        guard let url = self.url(forResource: filename, withExtension: nil) else {
//            fatalError("Error: Could not find \(filename) in bundle.")
//        }
//
//        // 2. Load the file data
//        guard let data = try? Data(contentsOf: url) else {
//            fatalError("Error: Could not load data from \(filename).")
//        }
//
//        // 3. Decode the data into the desired type
//        guard let decodedData = try? JSONDecoder().decode(T.self, from: data) else {
//            fatalError("Error: Could not decode \(filename) into \(T.self).")
//        }
//
//        return decodedData
//    }
//}

import Foundation

extension Bundle {
    func decode<T: Decodable>(filename: String, as type: T.Type) -> T? {
        // 1. Locate the file
        guard let url = self.url(forResource: filename, withExtension: nil) else {
            print("❌ Error: Could not find \(filename) in bundle.")
            return nil
        }

        do {
            // 2. Load the file data
            let data = try Data(contentsOf: url)
            
            // 3. Decode the data into the desired type
            let decodedData = try JSONDecoder().decode(T.self, from: data)
            return decodedData
            
        } catch {
            // Print detailed decoding error
            print("❌ Failed to load or decode \(filename): \(error)")
            return nil
        }
    }
}
