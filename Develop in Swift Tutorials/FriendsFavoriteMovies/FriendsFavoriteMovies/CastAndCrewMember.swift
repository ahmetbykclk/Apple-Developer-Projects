//
//  CastAndCrewMember.swift
//  FriendsFavoriteMovies
//
//  Created by Ahmet Büyükçelik on 10.07.2025.
//

import Foundation
import SwiftData

@Model
class CastAndCrewMember {
    var name: String
    var movies: [Movie] = []
    
    init(name: String) {
        self.name = name
    }
} 
