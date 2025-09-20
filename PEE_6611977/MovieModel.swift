//
//  MovieModel.swift
//  PEE_6611977
//
//  Created by Swan Htet Aung on 20/9/25.
//

import Foundation

struct Movies: Codable {
    let movies: [MovieModel]
}



struct MovieModel: Codable, Identifiable {
    let id: Int
    let titleEN: String
    let posterUrl: String
    let releaseDate: String
    let genre: String
    let nowShowing: String?
    
    enum CodingKeys: String, CodingKey {
        case titleEN = "title_en"
        case posterUrl = "poster_url"
        case releaseDate = "release_date"
        case nowShowing = "now_showing"
        case id, genre
    }
    
    var formattedReleaseDate: String {
        let inputFormatter = DateFormatter()
        inputFormatter.dateFormat = "yyyy-MM-dd"
        
        if let date = inputFormatter.date(from: releaseDate) {
            let outputFormatter = DateFormatter()
            outputFormatter.dateFormat = "MMM d, yyyy"
            return outputFormatter.string(from: date)
        }
        
        return releaseDate
    }
}
