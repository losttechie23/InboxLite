//
//  DetailView.swift
//  InboxLite
//
//  Created by Priya Pappachen Yohannan on 2/20/26.
//

import SwiftUI

struct DetailView: View {
    @State private var message: Message
    var viewModel: InboxViewModel

    init(message: Message, viewModel: InboxViewModel) {
        self._message = State(initialValue: message)
        self.viewModel = viewModel
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(message.title)
                .font(.title)

            Text(message.body)
                .font(.body)
                .foregroundStyle(.secondary)

            Divider()

            Toggle("Mark as Read", isOn: $message.isRead)

            Button {
                message.isStarred.toggle()
            } label: {
                Label(
                    message.isStarred ? "Unstar" : "Star",
                    systemImage: message.isStarred ? "star.fill" : "star"
                )
                .foregroundColor(message.isStarred ? .yellow : .gray)
            }

            Spacer()
        }
        .padding()
        .navigationTitle("Detail")
        .navigationBarTitleDisplayMode(.inline)
    }
}
