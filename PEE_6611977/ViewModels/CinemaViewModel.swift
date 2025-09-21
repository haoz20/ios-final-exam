//
//  CinemaViewModel.swift
//  PEE_6611977
//
//  Created by Swan Htet Aung on 20/9/25.
//

import Foundation
import Alamofire

@Observable
class CinemaViewModel {
    var cinemas: [Cinema] = []
    private var cinemasDTO: [CinemaModel] = []
    let apiUrl = "https://www.majorcineplex.com/apis/get_cinema"
    
    init() {
        loadCinemas()
    }
    
    private func loadCinemas() {
        AF.request(apiUrl)
            .response { response in
                switch response.result {
                case .success(let data):
                    do {
                        let decoder = JSONDecoder()
                        let cinemasResponse = try decoder.decode(Cinemas.self, from: data!)
                        self.cinemasDTO = cinemasResponse.cinemas
                        self.cinemas = self.cinemasDTO.map { Cinema(from: $0)}
                    } catch {
                        
                    }
                case .failure(let error):
                    print("Network request error: \(error)")
                }
            }
        
    }
    
}
