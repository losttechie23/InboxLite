//
//  Message.swift
//  InboxLite
//
//  Created by Priya Pappachen Yohannan on 2/20/26.
//

import Foundation

struct Message: Identifiable, Hashable {
    let id: UUID
    var title: String
    var body: String
    var isStarred: Bool
    var isRead: Bool
}
