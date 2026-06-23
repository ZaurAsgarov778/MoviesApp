//
//  ShowImagesViewModel.swift
//  Tvmaze
//
//  Created by Zaur Asgarov on 26.05.26.
//

import Foundation
import Combine

class ShowImagesViewModel: ObservableObject{
    @Published var images: [ShowImageModel] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String? = nil
    private let api = GetShowImagesService()
    
    func loadImages(id: Int){
        isLoading = true
        api.fetchShowImages(id: id){ result in
            self.isLoading = false
            
            switch result{
            case .success(let images):
                self.images = images
            
            case .failure(let error):
                self.errorMessage = error.localizedDescription
            }
        }
    }
}
