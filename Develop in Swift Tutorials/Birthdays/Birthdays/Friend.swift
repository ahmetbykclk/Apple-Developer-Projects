//
//  Friend.swift
//  Birthdays
//
//  Created by Ahmet Büyükçelik on 10.07.2025.
//

import Foundation
import SwiftData

@Model
class Friend {
    var name: String
    var birthday: Date
    var notes: String
    var gifts: [Gift]
    
    init(name: String, birthday: Date, notes: String = "", gifts: [Gift] = []) {
        self.name = name
        self.birthday = birthday
        self.notes = notes
        self.gifts = gifts
    }
    
    var isBirthdayToday: Bool {
        Calendar.current.isDateInToday(birthday)
    }
    
    static let sampleData: [Friend] = [
        Friend(name: "Ahmet", birthday: Calendar.current.date(from: DateComponents(year: 1997, month: 7, day: 10))!, notes: "En iyi arkadaşım.", gifts: [Gift(title: "Kitap"), Gift(title: "Çikolata", isPurchased: true)]),
        Friend(name: "Zeynep", birthday: Calendar.current.date(from: DateComponents(year: 1995, month: 3, day: 18))!, notes: "Lise arkadaşı.", gifts: [Gift(title: "Çiçek")]),
        Friend(name: "Mert", birthday: Calendar.current.date(from: DateComponents(year: 2000, month: 12, day: 1))!)
    ]
}
