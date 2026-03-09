//
//  JsonLoader.swift
//  Fish_Aquarium
//
//  Created by Tanmay Gandhi on 03/12/25.
//

import Foundation

class JSONLoader {
    static func loadFish() -> [Fish] {
        guard let url = Bundle.main.url(forResource: "fishes", withExtension: "json"),
              let data = try? Data(contentsOf: url) else {
            print("Failed to load fish.json")
            return []
        }

        do {
            let decoder = JSONDecoder()
            return try decoder.decode([Fish].self, from: data)
        } catch {
            print("Decoding error:", error)
            return []
        }
    }
}
