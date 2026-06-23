//
//  GetSeasonsAPI.swift
//  Tvmaze
//
//  Created by Zaur Asgarov on 14.05.26.
//

import Foundation

class GetSeasonsService {
    func fetchSeasons(showId: Int , completion: @escaping(Result<[SeasonModel], Error>) -> Void){
        guard let sUrl = URL(string: "https://api.tvmaze.com/shows/\(showId)/seasons") else {
            return
        }
        
        URLSession.shared.dataTask(with: sUrl) { data, response , error in
            if let error = error{
                DispatchQueue.main.async {
                    completion(.failure(error))
                }
                return
            }
            
            guard let data = data else{return}
            
            do{
                let seasons = try JSONDecoder().decode([SeasonModel].self, from: data)
                DispatchQueue.main.async {
                    completion(.success(seasons))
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
