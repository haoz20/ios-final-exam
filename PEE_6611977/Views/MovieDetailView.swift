// MovieDetailView.swift

import SwiftUI
import SDWebImageSwiftUI
import AVKit

struct MovieDetailView: View {
    // Let the view accept a movie object
    let movie: MovieModel
    @State private var showVideoPlayer = false
    @State private var player: AVPlayer?
    
    var body: some View {
        ScrollView {
            ZStack {
                if showVideoPlayer {
                    // If true, show the VideoPlayer
                    if let player = player {
                        VideoPlayer(player: player)
                            .aspectRatio(contentMode: .fit)
                    }
                } else {
                    // If false, show the poster and play button
                    WebImage(url: URL(string: movie.wideScreenUrl ?? ""))
                        .resizable()
                        .indicator(.activity)
                        .aspectRatio(contentMode: .fit)
                    
                    // Play Button
                    if let trailerUrlString = movie.trMp4, let url = URL(string: trailerUrlString) {
                        Button(action: {
                            // ✨ 4. Create and play the video, then toggle the view
                            let avPlayer = AVPlayer(url: url)
                            self.player = avPlayer
                            self.showVideoPlayer = true
                            avPlayer.play()
                        }) {
                            Image(systemName: "play.circle.fill")
                                .font(.system(size: 70))
                                .foregroundColor(.white.opacity(0.8))
                                .shadow(radius: 10)
                        }
                    }
                }
            }
            .ignoresSafeArea(edges: .top)
            
            // Movie Info Section
            VStack(alignment: .leading, spacing: 12) {
                Text(movie.titleEN)
                    .font(.largeTitle)
                    .fontWeight(.bold)
                
                // Genre, Date, and Duration labels
                HStack {
                    Label(movie.genre, systemImage: "tag.fill")
                    Spacer()
                    Label(movie.formattedReleaseDate, systemImage: "calendar")
                    Spacer()
                }
                .font(.subheadline)
                .foregroundColor(.secondary)
                
                Divider()
                
                // Synopsis Section
                if let synopsis = movie.synopsis, !synopsis.isEmpty {
                    Text("Synopsis")
                        .font(.title2)
                        .fontWeight(.semibold)
                    
                    Text(synopsis)
                        .font(.body)
                        .foregroundColor(.secondary)
                }
                
            }
            .padding()
        }
    }
}
