// GENERATED from @smartico/public-api 0.0.466 — DO NOT EDIT.
// Regenerate: cd codegen && npm run gen

import Foundation

public struct TSawHistory: Codable, Hashable, Sendable {
    /// Full template of the game on protocol version 1. On version 2+ only the game id, type, name, thumbnail and the won prize (as the only item of prizes); use saw_game_type_id, saw_template_name, saw_template_thumbnail, prize, and getMiniGames() for the full prize list
    public var template: SAWTemplate?
    /// ID of the mini-game template
    public var saw_template_id: Int64?
    /// The saw_prize_id that user won, details of the prize can be found in the mini-game definition
    public var saw_prize_id: Int64?
    /// Amount of prizes in stock
    public var prize_amount: Double?
    /// Request ID that client is sending to show history
    public var client_request_id: String?
    /// Flag indicating to show whether prize in the mini-game claimed or not
    public var is_claimed: Bool?
    /// Win prize date in milliseconds
    public var create_date_ts: Int64?
    /// Claimed prize date in milliseconds
    public var acknowledge_date_ts: Int64?
    /// Game type of the mini-game
    public var saw_game_type_id: Int64?
    /// Translated name of the mini-game
    public var saw_template_name: String?
    /// Thumbnail image URL of the mini-game
    public var saw_template_thumbnail: String?
    /// The won prize, same shape as an item of template.prizes. A lost spin carries the game's NO_PRIZE item (prize_type_id = SAWPrizeType.NO_PRIZE). Null only if the prize could not be resolved
    public var prize: SAWPrize?

    public init(
        template: SAWTemplate? = nil,
        saw_template_id: Int64? = nil,
        saw_prize_id: Int64? = nil,
        prize_amount: Double? = nil,
        client_request_id: String? = nil,
        is_claimed: Bool? = nil,
        create_date_ts: Int64? = nil,
        acknowledge_date_ts: Int64? = nil,
        saw_game_type_id: Int64? = nil,
        saw_template_name: String? = nil,
        saw_template_thumbnail: String? = nil,
        prize: SAWPrize? = nil
    ) {
        self.template = template
        self.saw_template_id = saw_template_id
        self.saw_prize_id = saw_prize_id
        self.prize_amount = prize_amount
        self.client_request_id = client_request_id
        self.is_claimed = is_claimed
        self.create_date_ts = create_date_ts
        self.acknowledge_date_ts = acknowledge_date_ts
        self.saw_game_type_id = saw_game_type_id
        self.saw_template_name = saw_template_name
        self.saw_template_thumbnail = saw_template_thumbnail
        self.prize = prize
    }

    public init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: AnyCodingKey.self)
        self.template = try c.lenientObject(SAWTemplate.self, "template")
        self.saw_template_id = try c.lenientInt64("saw_template_id")
        self.saw_prize_id = try c.lenientInt64("saw_prize_id")
        self.prize_amount = try c.lenientDouble("prize_amount")
        self.client_request_id = try c.lenientString("client_request_id")
        self.is_claimed = try c.lenientBool("is_claimed")
        self.create_date_ts = try c.lenientInt64("create_date_ts")
        self.acknowledge_date_ts = try c.lenientInt64("acknowledge_date_ts")
        self.saw_game_type_id = try c.lenientInt64("saw_game_type_id")
        self.saw_template_name = try c.lenientString("saw_template_name")
        self.saw_template_thumbnail = try c.lenientString("saw_template_thumbnail")
        self.prize = try c.lenientObject(SAWPrize.self, "prize")
    }
}
