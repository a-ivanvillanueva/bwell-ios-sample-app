//
//  SkeletonView.swift
//  bwell-swift-ios
//
//  Created by Ivan Villanueva on 19-11-2026.
//

import Foundation
import SwiftUI

struct SkeletonView: View {
    @State private var animationOffset: CGFloat = -1

    var body: some View {
        GeometryReader { geometry in
            RoundedRectangle(cornerRadius: 6)
                .fill(.hairline)
                .overlay (
                    Rectangle()
                        .fill(
                            LinearGradient(
                                colors: [
                                    .hairline,
                                    .white.opacity(0.4),
                                    .hairline
                                ],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        ).offset(x: animationOffset * geometry.size.width)
                ).clipped()
        }
        .onAppear {
            withAnimation(.linear(duration: 1.5).repeatForever(autoreverses: false)) {
                animationOffset = 2
            }
        }
    }
}

#Preview {
    ZStack(alignment: .leading) {
        Color.canvas
            .ignoresSafeArea()

        VStack(alignment: .leading) {
            SkeletonView()
                .frame(width: 200, height: 20, alignment: .leading)

            Spacer()
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
