//
//  CinemaModel.swift
//  PEE_6611977
//
//  Created by Swan Htet Aung on 20/9/25.
//

import Foundation
import SwiftData

@Model
class Cinema {
    var id: String
    var cinemaNameEN: String
    var zoneNameEN: String
    var brandName: String
    var isFavorite: Bool = false

    var imageName: String {
        switch brandName {
        case "Paragon Cineplex":
            return "paragon"
        case "Icon Cineconic":
            return "icon"
        case "Quartier Cineart":
            return "emq"
        case "Imax Laser":
            return "imax"
        default:
            return "major"
        }
        
    }
    
    init(from dto: CinemaModel, isFavorite: Bool = false) {
        self.id = dto.id
        self.cinemaNameEN = dto.cinemaNameEN
        self.zoneNameEN = dto.zoneNameEN
        self.brandName = dto.brandName
        self.isFavorite = isFavorite
    }
    
}


struct Cinemas: Codable {
    let cinemas: [CinemaModel]
    
}

struct CinemaModel: Codable, Identifiable {
    let id: String
    let cinemaNameEN: String
    let zoneNameEN: String
    let brandName: String

    
    enum CodingKeys: String, CodingKey {
        case id = "cinema_id"
        case cinemaNameEN = "cinema_name_en"
        case zoneNameEN = "zone_name_en"
        case brandName = "brand_name_en"
    }
    
}
