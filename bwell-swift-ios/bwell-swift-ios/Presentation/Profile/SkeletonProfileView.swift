//
//  SkeletonProfileView.swift
//  bwell-swift-ios
//
//  Created by Ivan Villanueva on 25-11-2026.
//

import Foundation
import SwiftUI

struct SkeletonProfileView: View {
    var body: some View {
        List {
            HStack {
                SkeletonView()
                    .frame(width: 56, height: 56)
                    .clipShape(Circle())

                VStack(alignment: .leading) {
                    SkeletonView()
                        .frame(width: 120, height: 22)

                    SkeletonView()
                        .frame(width: 80, height: 14)
                }
            }
            .listRowInsets(EdgeInsets())
            .listRowBackground(Color.clear)

            Section("Personal") {
                SkeletonProfileListItem(title: .Profile.birthdate, width: 120)
                SkeletonProfileListItem(title: .Profile.gender, width: 60)
                SkeletonProfileListItem(title: .Profile.language, width: 80)
            }

            Section("Contact") {
                SkeletonProfileListItem(title: .Profile.email, width: 150)
                SkeletonProfileListItem(title: .Profile.work, width: 90)
                SkeletonProfileListItem(title: .Profile.home, width: 90)
                SkeletonProfileListItem(title: .Profile.mobile, width: 90)
            }

            Section("Address") {
                VStack(alignment: .leading) {
                    SkeletonView()
                        .frame(width: 170, height: 17)

                    SkeletonView()
                        .frame(width: 140, height: 17)
                }
            }
        }.scrollDisabled(true)
    }
}

private struct SkeletonProfileListItem: View {
    var title: LocalizedStringResource
    var width: Double

    var body: some View {
        HStack {
            Text(title)
                .foregroundStyle(.ink)

            Spacer()

            SkeletonView()
                .frame(width: width, height: 16)
        }
    }
}

#Preview {
    SkeletonProfileView()
}
