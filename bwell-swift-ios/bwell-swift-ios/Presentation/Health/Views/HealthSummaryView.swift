//
//  HealthSummaryView.swift
//  bwell-swift-ios
//
//  Created by Ivan Villanueva on 28/10/25.
//
import Foundation
import SwiftUI

struct HealthSummaryView: View {
    @StateObject private var viewModel: LoadableViewModel<[HealthCategory: Int]>

    init(viewModel: @autoclosure @escaping () -> LoadableViewModel<[HealthCategory: Int]>) {
        _viewModel = StateObject(wrappedValue: viewModel())
    }

    var body: some View {
        NavigationStack {
            List {
                ForEach(HealthCategory.allCases) { category in
                    NavigationLink(value: AppRoute.healthGroups(category)) {
                        HStack(alignment: .center) {
                            HStack(alignment: .firstTextBaseline) {
                                Image(systemName: category.icon)
                                    .padding(.all, 5)
                                    .font(.system(size: 16))
                                    .foregroundStyle(.white)
                                    .background(category.iconColor)
                                    .clipShape(RoundedRectangle(cornerRadius: 8))

                                Text(String(localized: category.title))
                                    .font(.system(size: 17, weight: .medium))
                                    .foregroundStyle(.ink)

                                Spacer()

                                if viewModel.isLoading {
                                    SkeletonView()
                                        .frame(width: 22, height: 18)
                                } else {
                                    Text("\(viewModel.value[category] ?? 0)")
                                        .font(.system(size: 17))
                                        .foregroundStyle(.muted)
                                }
                            }
                            Spacer()
                        }
                    }
                }
            }
            .scrollContentBackground(.hidden)
            .scrollDisabled(true)
            .background(.canvas)
            .navigationTitle(.Health.healthTitle)
            .task {
                await viewModel.load()
            }
        }
    }
}

#Preview {
    HealthSummaryView(viewModel: AppContainer.preview.makeHealthSummaryViewModel())
}
