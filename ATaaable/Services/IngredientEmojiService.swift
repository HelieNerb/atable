//
//  emojiService.swift
//  ATaaable
//
//  Created by Hélie Bern on 12/06/2026.
//

import Foundation
import FoundationModels

struct IngredientEmojiService {
    func emoji(for ingredient: String) async -> String {
        let model = SystemLanguageModel.default
        
        guard case .available = model.availability else { return "" }
        
        let session = LanguageModelSession()
        let response = try? await session.respond(
            to: "Give a single emoji that best represents this food ingredient: \(ingredient). Emoji only. The given ingredient may be in any language, find the correct food emoji accordingly and reply with a single emoji, nothing else"
        )
        return response?.content ?? ""
        
    }
}
