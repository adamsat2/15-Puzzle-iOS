//
//  AppFont.swift
//  15-Puzzle
//

import SwiftUI

enum AppFont {
    enum RubikWeight: String {
        case bold = "Rubik-Bold"
        case extraBold = "Rubik-ExtraBold"
    }
    
    static func rubik(_ weight: RubikWeight, size: CGFloat, relativeTo textStyle: Font.TextStyle) -> Font {
        .custom(weight.rawValue, size: size, relativeTo: textStyle)
    }
    
    static func rubik(_ weight: RubikWeight, fixedSize: CGFloat) -> Font {
        .custom(weight.rawValue, fixedSize: fixedSize)
    }
}
