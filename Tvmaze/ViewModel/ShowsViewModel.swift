//
//  ViewModel.swift
//  Tvmaze
//
//  Created by Zaur Asgarov on 07.05.26.
//

import Foundation
import Combine

class ShowsViewModel: ObservableObject{
    @Published var shows: [ShowModel] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String? = nil
    private let api = GetShowsService()
    
    func loadShows(){
        self.isLoading = true
        api.fetchShows{ result in
            self.isLoading = false
            
            switch result{
            case .success(let shows):
                self.shows = shows
                
            case .failure(let error):
                self.errorMessage = error.localizedDescription
            }
        }
    }
    
}

