//
//  InboxView.swift
//  InboxLite
//
//  Created by Priya Pappachen Yohannan on 2/20/26.
//

import SwiftUI

struct InboxView: View {
    @StateObject private var viewModel = InboxViewModel()

    var body: some View {
        NavigationStack {
            ZStack {
                List(viewModel.messages, id: \.self) { message in
                    NavigationLink(value: message) {
                        MessageRowView(message: message) {
                            viewModel.toggleStar(message)
                        }
                    }
                }
                .navigationDestination(for: Message.self) { message in
                    DetailView(message: message, viewModel: viewModel)
                }

                if viewModel.isLoading {
                    ProgressView("Loading\u{2026}")
                }
            }
            .navigationTitle("Inbox")
            .task {
                await viewModel.load()
            }
            .refreshable {
                await viewModel.load()
            }
        }
    }
}
