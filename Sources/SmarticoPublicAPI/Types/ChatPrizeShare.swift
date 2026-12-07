// GENERATED from @smartico/public-api 0.0.466 — DO NOT EDIT.
// Regenerate: cd codegen && npm run gen

import Foundation

/// A mini-game prize shared into a room (`extra` of a `prize_share` message). Texts are in the sharer's language.
public struct ChatPrizeShare: Codable, Hashable, Sendable {
    /// Id of the mini-game.
    public var saw_template_id: Int64?
    /// Name of the mini-game.
    public var game_name: String?
    /// Id of the prize.
    public var prize_id: Int64?
    /// Name of the prize.
    public var prize_name: String?
    /// Image of the prize, or null.
    public var prize_image_url: String?

    public init(
        saw_template_id: Int64? = nil,
        game_name: String? = nil,
        prize_id: Int64? = nil,
        prize_name: String? = nil,
        prize_image_url: String? = nil
    ) {
        self.saw_template_id = saw_template_id
        self.game_name = game_name
        self.prize_id = prize_id
        self.prize_name = prize_name
        self.prize_image_url = prize_image_url
    }

    public init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: AnyCodingKey.self)
        self.saw_template_id = try c.lenientInt64("saw_template_id")
        self.game_name = try c.lenientString("game_name")
        self.prize_id = try c.lenientInt64("prize_id")
        self.prize_name = try c.lenientString("prize_name")
        self.prize_image_url = try c.lenientString("prize_image_url")
    }
}
