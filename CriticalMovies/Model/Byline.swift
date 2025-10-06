//
//  Byline.swift
//  CriticalMovies
//
//  Created by Phillip Baker on 16/01/2024.
//

import Foundation

struct Byline: Decodable {
    let author: String
    
    enum CodingKeys: String, CodingKey {
        case author = "original"
    }
}
