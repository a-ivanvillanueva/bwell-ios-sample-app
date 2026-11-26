//
//  LaunchView.swift
//  bwell-swift-ios
//
//  Created by Ivan Villanueva on 12/11/25.
//
import Foundation
import SwiftUI

struct LaunchView: View {
    let container: AppContainer

    @StateObject private var viewModel: LaunchViewModel

    init(container: AppContainer, viewModel: LaunchViewModel) {
        self.container = container
        _viewModel = StateObject(wrappedValue: container.makeLaunchViewModel())
    }

    var body: some View {
        Group {
            if viewModel.isCheckingSession {
                ZStack {
                    Color.indigoBrand.ignoresSafeArea()

                    Image("bwell-logo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 150)
                        .padding(.bottom, 40)
                }.task {
                    await viewModel.checkSession()
                }
            } else {
                RootView(container: container)
            }
        }
    }
}

@MainActor
final class LaunchViewModel: ObservableObject {
    private let session: SessionRepository
    private let apiKeyStore: APIKeyStore

    @Published var isCheckingSession: Bool = true

    init(session: SessionRepository, apiKeyStore: APIKeyStore) {
        self.session = session
        self.apiKeyStore = apiKeyStore
    }

    func checkSession() async {
        Log.sdk.info("Launch: checking")

        defer {
            Log.sdk.info("Launch: done")
            isCheckingSession = false
        }

        guard let apiKey = apiKeyStore.getAPIKey() else {
            Log.sdk.info("Launch: no key")
            return
        }

        do {
            try await session.start(apiKey: apiKey)
            Log.sdk.info("Launch: started")
            await session.restoreSession()
        } catch {
            Log.sdk.error("Launch: SDK start failed: \(error.localizedDescription)")
        }
    }
}
