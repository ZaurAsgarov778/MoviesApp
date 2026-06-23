//
//  EpisodesView.swift
//  Tvmaze
//
//  Created by Zaur Asgarov on 19.05.26.
//

import SwiftUI

struct EpisodesView: View {
    let seasonId: Int
    @StateObject private var viewModel = EpisodesViewModel()
    
    var body: some View {
        VStack{
            if viewModel.isLoading {
                Text("Yuklenir...")
            }else if let error = viewModel.errorMessage{
                Text("Xeta var: \(error)")
            }else{
                ScrollView{
                    ForEach(viewModel.episodes){ episode in
                        HStack(spacing: 5){
                            if let imageurl = episode.image?.original{
                                let url = URL(string: imageurl)
                                AsyncImage(url: url) { image in
                                    image
                                        .resizable()
                                        .aspectRatio(contentMode: .fill)
                                        .scaledToFill()
                                }placeholder: {
                                    ProgressView()
                                }
                                //.frame(height: 90)
                                .frame(width: 200)
                                .clipped()
                            }
                            
                            VStack(alignment: .leading){
                                Text(episode.name ?? "N/A")
                                Text("Episode \(episode.number ?? 0)")
                                Text("Season \(episode.season ?? 0)")
                                Text("Date: \(episode.airdate ?? "N/A")")
                                Text("Time: \(episode.airtime ?? "N/A")")
                                HStack{
                                    Image(systemName: "star.fill")
                                        .foregroundStyle(.yellow)
                                    Text(String(episode.rating?.average ?? 0.0).prefix(3))
                                }
                            }
                        }
                        .padding(5)
                    }
                }
            }
        }
        .navigationTitle("EPISODES")
        .onAppear{
            viewModel.loadEpisodes(seasonId: seasonId)
        }
    }
}

