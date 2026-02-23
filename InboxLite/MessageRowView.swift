//
//  MessageRowView.swift
//  InboxLite
//
//  Created by Priya Pappachen Yohannan on 2/20/26.
//

import SwiftUI

struct MessageRowView: View {
    let message: Message
    var onToggleStar: () -> Void

    var body: some View {
        HStack {
            Circle()
                .fill(message.isRead ? Color.clear : Color.blue)
                .frame(width: 10, height: 10)

            Text(message.title)
                .lineLimit(1)

            Spacer()

            Button {
                onToggleStar()
            } label: {
                Image(systemName: message.isStarred ? "star.fill" : "star")
                    .foregroundColor(message.isStarred ? .yellow : .gray)
            }
            .buttonStyle(.plain)
        }
    }
}
