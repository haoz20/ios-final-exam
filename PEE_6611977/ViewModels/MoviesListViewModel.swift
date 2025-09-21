//
//  MoviesListViewModel.swift
//  PEE_6611977
//
//  Created by Swan Htet Aung on 20/9/25.
//

import Foundation
import Alamofire

@Observable

class MoviesListViewModel {
    var allMovies: [MovieModel] = []
    var filteredMovies: [MovieModel] = []
    
    let apiUrl = "https://www.majorcineplex.com/apis/get_movie_avaiable"
    
    init() {
        fetchMovies()
    }
    
    var selectedSegment: Segment = .nowShowing {
        didSet {
            filterMovies()
        }
    }
    
    enum Segment: String, CaseIterable {
        case nowShowing = "Now Showing"
        case upcoming = "Upcoming"
    }
    
    func fetchMovies() { // Note: Removed 'async' as it's not used correctly here
        AF.request(apiUrl)
            .response { response in
                switch response.result {
                case .success(let data):
                    do {
                        let decoder = JSONDecoder()
                        let moviesResponse = try decoder.decode(Movies.self, from: data!)
                        DispatchQueue.main.async {
                            self.allMovies = moviesResponse.movies
                            self.filterMovies() // Perform the initial filter
                        }
                    } catch {
                        
                    }
                case .failure(let error):
                    print("Network request error: \(error)")
                }
            }
    }
    
    func filterMovies() {
        switch selectedSegment {
        case .nowShowing:
            filteredMovies = allMovies.filter { $0.nowShowing == "1" }
        case .upcoming:
            filteredMovies = allMovies.filter { $0.nowShowing == "" }
        }
    }
}

