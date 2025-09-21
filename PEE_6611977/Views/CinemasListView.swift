//
//  CinemasListView.swift
//  PEE_6611977
//
//  Created by Swan Htet Aung on 20/9/25.
//

import SwiftUI
import SDWebImageSwiftUI

struct CinemasListView: View {
    
    @State private var cinemaVM: CinemaViewModel = CinemaViewModel()
    @State private var isFavoritedSelected: Bool = false
    
    var filteredCinemas: [Cinema] {
        if isFavoritedSelected {
            
            // If "Favorite" is selected, show only favorited cinemas
            return cinemaVM.cinemas.filter { $0.isFavorite }
        } else {
            // Otherwise, show all cinemas
            print(cinemaVM.cinemas)
            return cinemaVM.cinemas
            
        }
    }
    
    var body: some View {
        NavigationStack {
            VStack {
                Picker("Filter", selection: $isFavoritedSelected) {
                    Text("All Cinemas").tag(false)
                    Text("Favorite").tag(true)
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)

                List(filteredCinemas) { cinema in
                    HStack(spacing: 16) {
                        Image(cinema.imageName) // Uses the computed property from the Cinema model
                            .resizable()
                            .scaledToFit()
                            .frame(width: 60, height: 60)
                            .cornerRadius(8)
                            .shadow(radius: 3)
                        
                        VStack(alignment: .leading, spacing: 4) {
                            Text(cinema.cinemaNameEN)
                                .font(.headline)
                                .fontWeight(.bold)
                            Text(cinema.zoneNameEN)
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                            Text(cinema.brandName)
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                        
                        Spacer()
                        
                        Button(action: {
                            cinema.isFavorite.toggle()
                        }) {
                            Image(systemName: cinema.isFavorite ? "star.fill" : "star")
                                .foregroundColor(.yellow)
                                .font(.title2)
                        }
                        .buttonStyle(.plain) // Keeps the entire row from being a button
                    }
                    .padding(.vertical, 8)
                }
            }
            .navigationTitle("Cinemas")
            .navigationBarTitleDisplayMode(.automatic)
        }
    }
}

#Preview {
    CinemasListView()
}
