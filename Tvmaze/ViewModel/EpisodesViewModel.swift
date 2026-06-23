//
//  EpisodeViewModel.swift
//  Tvmaze
//
//  Created by Zaur Asgarov on 19.05.26.
//

import Foundation
import Combine

class EpisodesViewModel: ObservableObject{
    @Published var episodes: [EpisodeModel] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String? = nil
    private let api = GetEpisodesService()
    
    func loadEpisodes(seasonId: Int){
        self.isLoading = true
        api.fetchEpisodes(seasonId: seasonId){ result in
            self.isLoading = false
            
            switch result{
            case .success(let episodes):
                self.episodes = episodes
                
            case .failure(let error):
                self.errorMessage = error.localizedDescription
            }
        }
    }
}
