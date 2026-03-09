//
//  Fish_Data.swift
//  Fish_Aquarium
//
//  Created by Tanmay Gandhi on 03/12/25.
//

import Foundation
import MapKit

import CoreLocation
import SwiftUI

struct FishLocationResolver {
    static func coordinate(for area: String) -> CLLocationCoordinate2D {
        let key = area.lowercased().trimmingCharacters(in: .whitespacesAndNewlines)
        
        switch key {
        case "south america (amazon basin)",
             "amazon basin",
             "amazon rainforest",
             "south america":       // assume central Amazon basin
            // Approximate central Amazon Basin
            return CLLocationCoordinate2D(latitude: -3.0, longitude: -60.0)
            
        case "amazon river", "amazon river basin":
            // Representative point on Amazon River (Brazil section) :contentReference[oaicite:0]{index=0}
            return CLLocationCoordinate2D(latitude: -2.163106, longitude: -55.126648)
            
        case "china":
            // Approximate center of China
            return CLLocationCoordinate2D(latitude: 35.0, longitude: 103.0)
            
        case "thailand":
            // Approximate center of Thailand
            return CLLocationCoordinate2D(latitude: 15.0, longitude: 101.0)
            
        case "southeast asia (hybrid species)", "southeast asia":
            // Approximate center of Southeast Asia region
            return CLLocationCoordinate2D(latitude: 10.0, longitude: 105.0)
            
        case "central america":
            // Approximate center of Central America
            return CLLocationCoordinate2D(latitude: 12.0, longitude: -85.0)
            
        default:
            // Fallback — world center or 0,0 — adjust as needed
            return CLLocationCoordinate2D(latitude: 0.0, longitude: 0.0)
        }
    }
}


struct FishLocation: Identifiable {
    let id = UUID()
    let coordinate: CLLocationCoordinate2D
}

struct Fish: Codable, Identifiable {
    let id: Int
    let nickName: String
    let realName: String
    let imgName: String
    let area: String
    let eating: String
    let mood: String
    let waterType: WaterType
    let careLevel: CareLevel
    let compatibleWith: String
    let priceRange: String
    let tankLevel: FishTier
    let compatibilityWarning: String

    enum CodingKeys: String, CodingKey {
        case id
        case nickName = "nick_name"
        case realName = "real_name"
        case imgName = "img_url"
        case area
        case eating
        case mood
        case waterType = "water_type"
        case careLevel = "care_level"
        case compatibleWith = "compatible_with"
        case tankLevel = "tank_level"
        case priceRange = "price_range"
        case compatibilityWarning = "compatibility_warning"
    }
 
}

// MARK: - Supporting enums

enum FishTier:  String, Codable {
    case Top, Mid, Bottom, MidTop, BottomMid, BottomLand

    static let topY: CGFloat = 135
    static let bottomY: CGFloat = 280

    static let totalHeight = bottomY - topY
    static let tierHeight = totalHeight / 3

    var yPosition: CGFloat {
        switch self {

        case .Top:
            return CGFloat.random(
                in: FishTier.topY...(FishTier.topY + FishTier.tierHeight)
            )

        case .Mid:
            return CGFloat.random(
                in: (FishTier.topY + FishTier.tierHeight)...(FishTier.topY + FishTier.tierHeight * 2)
            )

        case .Bottom, .BottomLand:
            return CGFloat.random(
                in: (FishTier.topY + FishTier.tierHeight * 2)...FishTier.bottomY
            )

        case .MidTop:
            return CGFloat.random(
                in: (FishTier.topY + FishTier.tierHeight * 0.7)...(FishTier.topY + FishTier.tierHeight * 1.5)
            )

        case .BottomMid:
            return CGFloat.random(
                in: (FishTier.topY + FishTier.tierHeight * 1.5)...FishTier.bottomY
            )
        }
    }

}

enum WaterType: String, Codable, CaseIterable {
    case fresh = "Freshwater"
    case salt = "Saltwater"
    case brackish = "Brackish"
   
    var backgroundColor: Color {
            switch self {
            case .fresh:
                return .blue.opacity(0.35)
            case .salt:
                return .teal.opacity(0.35)
            case .brackish:
                return .green.opacity(0.35)
           
            }
        }
    
    var wallpaperType: String {
        switch self {
        case .fresh:
            return "freshwater_wallpaper"
        case .salt:
            return "sea_wallpaper"
        case .brackish:
            return "brakish_wallpaper"
       
        }
    }
    
}

enum CareLevel: String, Codable {
    case beginner = "Beginner"
    case intermediate = "Intermediate"
    case advanced = "Advanced"
    case unknown = "Unknown"

    init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        let raw = try container.decode(String.self)
        self = CareLevel(rawValue: raw) ?? .unknown
    }
}
