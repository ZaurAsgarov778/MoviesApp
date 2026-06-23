//
//  ShowImageModel.swift
//  Tvmaze
//
//  Created by Zaur Asgarov on 26.05.26.
//

import Foundation

struct ShowImageModel: Codable , Hashable, Identifiable {
    let id: Int
    let resolutions: ResolutionsModel?
}
