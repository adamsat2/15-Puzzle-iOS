//
//  HeaderView.swift
//  15-Puzzle
//

import SwiftUI

struct HeaderView: View {
    var primaryColor: Color = .mint
    
    var body: some View {
        Text("15 Puzzle")
            .font(AppFont.rubik(.extraBold, size: 42, relativeTo: .largeTitle))
            .foregroundStyle(primaryColor)
    }
}

#Preview {
    HeaderView()
}
