//
//  HealthGroupsView.swift
//  bwell-swift-ios
//
//  Created by Ivan Villanueva on 19-10-2026.
//

import Foundation
import SwiftUI

struct HealthGroupsView: View {
    @EnvironmentObject private var router: NavigationRouter
    @StateObject private var viewModel: LoadableViewModel<[HealthGroup]>

    let category: HealthCategory

    init(category: HealthCategory,
         viewModel: @autoclosure @escaping () -> LoadableViewModel<[HealthGroup]>) {
        self.category = category
        _viewModel = StateObject(wrappedValue: viewModel())
    }

    var body: some View {
        ZStack {
            Color.canvas
                .ignoresSafeArea()

            if let message = viewModel.errorMessage, viewModel.value.isEmpty {

                HealthGroupsErrorView(errorMessage: message)

            } else if viewModel.isLoading && viewModel.value.isEmpty {

                SkeletonHealthGroupsView()

            } else {
                List(viewModel.value) { group in
                    NavigationLink(value: AppRoute.healthRecords(category: category, group: group)) {
                        if let name = group.name {
                            Text("\(name)")
                                .font(.system(size: 17))
                        }
                    }
                }
                .scrollContentBackground(.hidden)
                .scrollDisabled(true)
                .background(.canvas)
            }
        }
        .navigationTitle(category.title)
        .task {
            await viewModel.load()
        }
    }
}

// MARK: Sekeleton View
private struct SkeletonHealthGroupsView: View {
    var body: some View {
        List {
            SkeletonListItemView(hasDescription: true,
                                 titleFrame: (width: 120, height: 18),
                                 descriptionFrame: (width: 70, height: 13))

            SkeletonListItemView(hasDescription: true,
                                 titleFrame: (width: 120, height: 18),
                                 descriptionFrame: (width: 70, height: 13))
        }
        .scrollContentBackground(.hidden)
        .scrollDisabled(true)
        .background(.canvas)
    }
}

// MARK: Error View
private struct HealthGroupsErrorView: View {
    @State private var phase: CGFloat = -1.0

    var errorMessage: String

    var body: some View {
        VStack(spacing: 10) {
            Image(systemName: "waveform.path.ecg")
                .font(.system(size: 60))
                .foregroundStyle(.alert)
                .overlay {
                    GeometryReader { geo in
                        LinearGradient(
                            colors: [.clear, .white.opacity(0.8), .clear],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                        .frame(width: geo.size.width * 0.4)
                        .offset(x: phase * geo.size.width)
                    }
                    .mask(Image(systemName: "waveform.path.ecg").font(.system(size: 60)))
                }
                .onAppear {
                    withAnimation(.linear(duration: 1.5).repeatForever(autoreverses: false)) {
                        phase = 1.2
                    }
                }

            Text(errorMessage)
                .foregroundStyle(.muted)
                .multilineTextAlignment(.center)
        }
    }
}

#Preview {
    HealthGroupsView(category: .carePlan,
                     viewModel: AppContainer.preview.makeHealthGroupsViewModel(for: .carePlan))
}
