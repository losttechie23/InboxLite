//
//  MockAPIClient.swift
//  InboxLite
//
//  Created by Priya Pappachen Yohannan on 2/20/26.
//

import Foundation

class MockAPIClient {
    static let shared = MockAPIClient()

    private let messageIDs: [UUID] = (0..<25).map { _ in UUID() }

    func fetchMessages() async -> [Message] {
        let delay = UInt64.random(in: 200_000_000...900_000_000)
        try? await Task.sleep(nanoseconds: delay)
        return buildMessages()
    }

    func fetchMessages(completion: @escaping ([Message]) -> Void) {
        DispatchQueue.global().async { [weak self] in
            guard let self else { return }
            Thread.sleep(forTimeInterval: Double.random(in: 0.2...0.9))
            completion(self.buildMessages())
        }
    }

    private func buildMessages() -> [Message] {
        messageIDs.enumerated().map { index, id in
            Message(
                id: id,
                title: "Message \(index + 1)",
                body: "Hi there — this is the body of message \(index + 1). Please review the attached document and let me know your thoughts by end of week.",
                isStarred: index % 5 == 0,
                isRead: index % 3 == 0
            )
        }
    }
}
