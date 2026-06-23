//
//  SeasonsViewModel.swift
//  Tvmaze
//
//  Created by Zaur Asgarov on 14.05.26.
//

import Foundation
import Combine

class SeasonsViewModel: ObservableObject {
    @Published var seasons: [SeasonModel] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String? = nil
    private let api = GetSeasonsService()

    func loadSeasons(id: Int) {
        isLoading = true
        api.fetchSeasons(showId: id){ result in
        
        self.isLoading = false
        
            switch result{
            case .success(let seasons):
                self.seasons = seasons
                
            case .failure(let error):
                self.errorMessage = error.localizedDescription
            }
        }
    }
}
