//
//  SearchViewModel.swift
//  Tvmaze
//
//  Created by Zaur Asgarov on 06.06.26.
//

import Foundation
import Combine

class SearchViewModel: ObservableObject {
    @Published var searchedFilms: [SearchModel] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String? = nil
    private let api = SearchService()
    
    func makeSearch(query: String){
        isLoading = true
        api.search(query: query){ result in
            
            self.isLoading = false
            
            switch result{
            case .success(let searchedFilms):
                self.searchedFilms = searchedFilms
                
            case .failure(let error):
                self.errorMessage = error.localizedDescription
            }
        }
    }
}
