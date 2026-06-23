//
//  TvMazeByIdViewModel.swift
//  Tvmaze
//
//  Created by Zaur Asgarov on 13.05.26.
//

import Foundation
import Combine

class ShowByIdViewModel: ObservableObject {
    @Published var show: ShowModel? = nil
    @Published var isLoading: Bool = false
    @Published var errorMessage: String? = nil
    private let api = GetShowByIdService()

    func loadsShow(id: Int) {
        isLoading = true
        api.fetchShowById(id: id){ result in
            
            self.isLoading = false
            
            switch result{
            case .success(let show):
                self.show = show
            
            case .failure(let error):
                self.errorMessage = error.localizedDescription
            }
        }
    }
}
