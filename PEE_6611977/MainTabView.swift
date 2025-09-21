//
//  MianTabView.swift
//  PEE_6611977
//
//  Created by Swan Htet Aung on 20/9/25.
//

import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            Tab("Movies", systemImage: "movieclapper") {
                MoviesListView()
            }
            Tab("Cinemas", systemImage: "building.2") {
                CinemasListView()
            }
        }
    }
}

#Preview {
    MainTabView()
}
