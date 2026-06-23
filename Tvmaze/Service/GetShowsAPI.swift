//
//  GetTvMazeAPI.swift
//  Tvmaze
//
//  Created by Zaur Asgarov on 07.05.26.
//

import Foundation

class GetShowsService{
    func fetchShows(completion: @escaping(Result<[ShowModel], Error>) -> Void){
        guard let pUrl = URL(string: "https://api.tvmaze.com/shows") else{
            return
        }
        
        URLSession.shared.dataTask(with: pUrl) { data, response, error in
            if let error = error{
                print(1)
                DispatchQueue.main.async {
                    completion(.failure(error))
                }
                return
            }
            
            guard let data = data else {return}
            print(2)
            
            do{
                let shows = try JSONDecoder().decode([ShowModel].self, from: data)
                DispatchQueue.main.async {
                    print(3)
                    completion(.success(shows))
                }
            }catch{
                DispatchQueue.main.async {
                    print(4)
                    completion(.failure(error))
                }
            }
        }
        .resume()
    }
}
