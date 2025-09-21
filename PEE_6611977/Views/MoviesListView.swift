//
//  MoviesListView.swift
//  PEE_6611977
//
//  Created by Swan Htet Aung on 20/9/25.
//

import SwiftUI
import SDWebImageSwiftUI

struct MoviesListView: View {
    
    @State private var vm: MoviesListViewModel = MoviesListViewModel()
    @State private var selectedMovie : MovieModel?
    
    let columns: [GridItem] = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16)
    ]
    
    var body: some View {
        
        NavigationStack {
            VStack {
                Picker("Filter Movies", selection: $vm.selectedSegment) {
                    ForEach(MoviesListViewModel.Segment.allCases, id: \.self) { segment in
                        Text(segment.rawValue).tag(segment)
                    }
                }
                .pickerStyle(.segmented)
                
                ScrollView() {
                    
                    LazyVGrid(columns: columns) {
                        ForEach(vm.filteredMovies, id:\.id) { movie in
                            MovieCardView(movie: movie)
                                .onTapGesture {
                                    self.selectedMovie = movie
                                }
                        }
                    }
                }
                
            }
            .navigationTitle("Minor Cineplex")
            .navigationBarTitleDisplayMode(.automatic)
            .padding(.horizontal)
            .sheet(item: $selectedMovie) { movie in
                MovieDetailView(movie: movie)
            }
            
        }
    }
    
}

struct MovieCardView: View {
    var movie: MovieModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            // Asynchronously load the movie poster
            WebImage(url: URL(string: movie.posterUrl))
                .resizable()
                .indicator(.activity) // Show an activity indicator while loading
                .transition(.fade(duration: 0.5))
                .aspectRatio(contentMode: .fill)
                .frame(height: 250)
                .clipped()
            
            // Container for movie details
            VStack(alignment: .leading, spacing: 4) {
                Text(movie.titleEN)
                    .font(.headline)
                    .fontWeight(.bold)
                    .lineLimit(2)
                    .minimumScaleFactor(0.8)
                
                Text(movie.genre)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .lineLimit(1)
                
                Text(movie.formattedReleaseDate)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .fontWeight(.semibold)
            }
            .padding([.horizontal, .bottom], 12)
            .padding(.top, 4)
        }
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 2)
    }
}

#Preview {
    MoviesListView()
}
