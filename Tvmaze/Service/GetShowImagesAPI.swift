//
//  GetShowImagesAPI.swift
//  Tvmaze
//
//  Created by Zaur Asgarov on 26.05.26.
//

import Foundation

class GetShowImagesService{
    func fetchShowImages(id: Int, completion: @escaping(Result<[ShowImageModel], Error>) -> Void){
        guard let url = URL(string: "https://api.tvmaze.com/shows/\(id)/images") else{
            return
        }
        
        URLSession.shared.dataTask(with: url){ data , response , error in
            if let error = error{
                DispatchQueue.main.async {
                    completion(.failure(error))
                }
                return
            }
            
            guard let data = data else{return}
            
            do{
                let images = try JSONDecoder().decode([ShowImageModel].self, from: data)
                DispatchQueue.main.async {
                    completion(.success(images))
                }
            }catch{
                DispatchQueue.main.async {
                    completion(.failure(error))
                }
            }
        }
        .resume()
    }
}
