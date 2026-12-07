// GENERATED from @smartico/public-api 0.0.466 — DO NOT EDIT.
// Regenerate: cd codegen && npm run gen

import Foundation

public struct AchievementTaskPublicMeta: Codable, Hashable, Sendable {
    public var name: String?
    public var display_progress_as_count: Bool?
    public var stage_image: String?
    public var priority: Int64?
    public var user_state_operations: JSON?
    /// Multiplier for a task whose target is relative to the player's recommended deposit or bet amount, or to the last deposit amount (target = multiplier × that amount). Used to fill the `{{suggested_amount}}` tag in the task texts.
    public var prop_to_prop_multiplier: Double?
    /// Multiplier of the task's recommended amount condition (e.g. last deposit >= 1.5 × recommended deposit), set only when it is not 1. The `{{suggested_value}}` tag shows the recommended amount × this multiplier: the amount the player has to reach.
    public var condition_multiplier: Double?

    public init(
        name: String? = nil,
        display_progress_as_count: Bool? = nil,
        stage_image: String? = nil,
        priority: Int64? = nil,
        user_state_operations: JSON? = nil,
        prop_to_prop_multiplier: Double? = nil,
        condition_multiplier: Double? = nil
    ) {
        self.name = name
        self.display_progress_as_count = display_progress_as_count
        self.stage_image = stage_image
        self.priority = priority
        self.user_state_operations = user_state_operations
        self.prop_to_prop_multiplier = prop_to_prop_multiplier
        self.condition_multiplier = condition_multiplier
    }

    public init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: AnyCodingKey.self)
        self.name = try c.lenientString("name")
        self.display_progress_as_count = try c.lenientBool("display_progress_as_count")
        self.stage_image = try c.lenientString("stage_image")
        self.priority = try c.lenientInt64("priority")
        self.user_state_operations = try c.lenientJSON("user_state_operations")
        self.prop_to_prop_multiplier = try c.lenientDouble("prop_to_prop_multiplier")
        self.condition_multiplier = try c.lenientDouble("condition_multiplier")
    }
}
