//
//  GetTvMazeByIdAPI.swift
//  Tvmaze
//
//  Created by Zaur Asgarov on 13.05.26.
//

import Foundation

class GetShowByIdService {
    func fetchShowById(id: Int, completion: @escaping(Result<ShowModel, Error>) -> Void){
        guard let sUrl = URL(string: "https://api.tvmaze.com/shows/\(id)") else {
            return
        }
        
        URLSession.shared.dataTask(with: sUrl) { data , response , error in
            if let error = error{
                DispatchQueue.main.async{
                    completion(.failure(error))
                }
                return
            }
            
            guard let data = data else{return}
            
            do{
                let shows = try JSONDecoder().decode(ShowModel.self, from: data)
                DispatchQueue.main.async{
                    completion(.success(shows))
                }
            }catch{
                DispatchQueue.main.async{
                    completion(.failure(error))
                }
            }
        }
        .resume()
    }
}
