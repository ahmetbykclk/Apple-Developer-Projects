//
//  HexagonLayout.swift
//  GratefulMoments
//
//  Created by Ahmet Büyükçelik on 22.10.2025.
//

import SwiftUI

enum HexagonLayout {
    case small
    case standard
    case large
    
    var size: CGFloat {
        switch self {
        case .small:
            return 150.0
        case .standard:
            return 200.0
        case .large:
            return 350.0
        }
    }
    
    var timestampBottomPadding: CGFloat {
        0.08
    }
    
    var textBottomPadding: CGFloat {
        0.25
    }
    
    var timestampHeight: CGFloat {
        size * (textBottomPadding - timestampBottomPadding)
    }
    
    var titleFont: Font {
        switch self {
        case .small:
            return .caption
        case .standard:
            return .headline
        case .large:
            return .title.bold()
        }
    }
    
    var bodyFont: Font {
        switch self {
        case .small:
            return .footnote
        case .standard:
            return .caption2
        case .large:
            return .body
        }
    }
}
