//
//  ListItemSekeltonView.swift
//  bwell-swift-ios
//
//  Created by Ivan Villanueva on 23-11-2026.
//

import Foundation
import SwiftUI

// MARK: Skeleton List Item with Icon
// MARK: Skeleton List Item View

struct SkeletonListItemView: View {
    @Environment(\.listItemIconAlignment) private var iconAlignment

    var hasIcon: Bool = false
    var hasDescription: Bool = false
    var titleFrame: (width: CGFloat, height: CGFloat)
    var descriptionFrame: (width: CGFloat, height: CGFloat) = (width: 0, height: 0)

    var body: some View {
        HStack(alignment: .center) {
            HStack(alignment: iconAlignment) {
                if hasIcon {
                    SkeletonView()
                        .frame(width: 32, height: 32)
                        .padding(.all, 5)
                }

                VStack(alignment: .leading) {
                    SkeletonView()
                        .frame(width: titleFrame.width, height: titleFrame.height)

                    if hasDescription {
                        SkeletonView()
                            .frame(width: descriptionFrame.width, height: descriptionFrame.height)
                    }
                }
            }

            Spacer()
        }
    }
}
// MARK: Skeleton List Item with Description


// MARK: Sekeleton List Item with trailing pill
struct SkeletonListItemWitPill: View  {
    var body: some View {
        HStack {
            SkeletonView()
                .frame(width: 170, height: 18)
                .padding(.all, 5)

            Spacer()

            SkeletonView()
                .frame(width: 62, height: 24)
                .clipShape(.capsule)
        }
    }
}
