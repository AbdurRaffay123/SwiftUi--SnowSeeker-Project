//
//  Bundle-Decodable.swift
//  SnowSeeker
//
//  Created by hst on 04/08/2025.
//

import Foundation

extension Bundle {
    func decode<T: Decodable>(_ file: String) -> T {
        // 1. Locate the JSON file in the app bundle
        guard let url = self.url(forResource: file, withExtension: nil) else {
            fatalError("Failed to locate \(file) in bundle.")
        }

        // 2. Load the contents of the file into a Data object
        guard let data = try? Data(contentsOf: url) else {
            fatalError("Failed to load \(file) from bundle.")
        }

        // 3. Create a decoder
        let decoder = JSONDecoder()

        // 4. Decode the data
        do {
            return try decoder.decode(T.self, from: data)
        } catch DecodingError.keyNotFound(let key, let context) {
            fatalError("Missing key '\(key.stringValue)' – \(context.debugDescription)")
        } catch DecodingError.typeMismatch(_, let context) {
            fatalError("Type mismatch – \(context.debugDescription)")
        } catch DecodingError.valueNotFound(_, let context) {
            fatalError("Missing value – \(context.debugDescription)")
        } catch DecodingError.dataCorrupted(_) {
            fatalError("Data corrupted – Invalid JSON.")
        } catch {
            fatalError("Failed to decode \(file): \(error.localizedDescription)")
        }
    }
}
