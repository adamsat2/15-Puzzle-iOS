//
//  TileView.swift
//  15-Puzzle
//

import SwiftUI

struct TileView: View {
    let number: Int
    var dimension: Int = 4
    var isHexMode: Bool = false
    var primaryColor: Color = .mint
    var isCorrectPosition: Bool = false
    
    @Environment(\.self) private var environment
    
    private var isBlank: Bool {
        number == dimension * dimension
    }
    
    private var displayText: String {
        isHexMode ? String(number, radix: 16, uppercase: true) : "\(number)"
    }
    
    private var cornerRadius: CGFloat {
        switch dimension {
        case 2: return 16
        case 3, 4: return 14
        case 5: return 11
        default: return 8
        }
    }
    
    private var fontSize: CGFloat {
        switch dimension {
        case 2: return 40
        case 3, 4: return 32
        case 5: return 24
        default: return 18
        }
    }
    
    /// Picks white or black text based on the resolved tile fill luminance so every palette stays legible.
    private var solvedTextColor: Color {
        let resolved = primaryColor.resolve(in: environment)
        let luminance = 0.2126 * Double(resolved.linearRed)
            + 0.7152 * Double(resolved.linearGreen)
            + 0.0722 * Double(resolved.linearBlue)
        return luminance > 0.50 ? .black : .white
    }
    
    var body: some View {
        ZStack {
            if !isBlank {
                RoundedRectangle(cornerRadius: cornerRadius)
                    .fill(Color(.systemBackground))
                    .overlay {
                        RoundedRectangle(cornerRadius: cornerRadius)
                            .fill(primaryColor.gradient)
                            .opacity(isCorrectPosition ? 1 : 0)
                            .animation(.easeInOut(duration: 0.22), value: isCorrectPosition)
                    }
                    .shadow(
                        color: isCorrectPosition ? primaryColor.opacity(0.28) : .black.opacity(0.15),
                        radius: 4,
                        x: 0,
                        y: 2
                    )
                
                Text(displayText)
                    .font(.system(size: fontSize, weight: .bold, design: .rounded))
                    .minimumScaleFactor(0.5)
                    .lineLimit(1)
                    .foregroundStyle(isCorrectPosition ? solvedTextColor : primaryColor)
                    .animation(.easeInOut(duration: 0.22), value: isCorrectPosition)
                    .contentTransition(.opacity)
                    .padding(4)
            } else {
                RoundedRectangle(cornerRadius: cornerRadius)
                    .fill(Color.clear)
            }
        }
        .aspectRatio(1, contentMode: .fit)
    }
}

private struct PaletteComparisonPreview: View {
    private let columns = Array(repeating: GridItem(.flexible(), spacing: 14), count: 2)
    
    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 14) {
                ForEach(ColorPalette.allPalettes) { palette in
                    VStack(spacing: 8) {
                        Text(palette.name)
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(.secondary)
                        
                        HStack(spacing: 12) {
                            TileView(
                                number: 7,
                                dimension: 4,
                                primaryColor: palette.primary,
                                isCorrectPosition: false
                            )
                            TileView(
                                number: 15,
                                dimension: 4,
                                primaryColor: palette.primary,
                                isCorrectPosition: true
                            )
                        }
                        .padding(12)
                        .background(
                            RoundedRectangle(cornerRadius: 18)
                                .fill(Color(.systemGray6))
                        )
                    }
                }
            }
            .padding()
        }
        .background(Color(.systemBackground))
    }
}

#Preview("Solved Palettes — Light") {
    PaletteComparisonPreview()
        .preferredColorScheme(.light)
}

#Preview("Solved Palettes — Dark") {
    PaletteComparisonPreview()
        .preferredColorScheme(.dark)
}
