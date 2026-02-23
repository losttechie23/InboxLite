//
//  InboxViewModel.swift
//  InboxLite
//
//  Created by Priya Pappachen Yohannan on 2/20/26.
//

import Foundation

class InboxViewModel: ObservableObject {
    @Published var messages: [Message] = []
    @Published var isLoading: Bool = false

    private let api = MockAPIClient.shared

    func load() async {
        isLoading = true
        api.fetchMessages { [weak self] fetched in
            self?.messages = fetched
            self?.isLoading = false
        }
    }

    func toggleStar(_ message: Message) {
        guard let index = messages.firstIndex(where: { $0.id == message.id }) else { return }
        messages[index].isStarred.toggle()
    }

    func updateRead(_ message: Message, isRead: Bool) {
        guard let index = messages.firstIndex(where: { $0.id == message.id }) else { return }
        messages[index].isRead = isRead
    }
}
