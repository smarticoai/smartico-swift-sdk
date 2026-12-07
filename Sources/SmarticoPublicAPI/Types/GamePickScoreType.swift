// GENERATED from @smartico/public-api 0.0.466 — DO NOT EDIT.
// Regenerate: cd codegen && npm run gen

import Foundation

/// GamePickScoreType defines what a MatchX player predicts in a round (`GamePickRound.score_type_id`) and how the
/// prediction is scored. It decides the prediction input and the format of `team1_user_selection` / `team2_user_selection`.
public enum GamePickScoreType {
    public static let ExactScore: Int64 = 1
    public static let PointsDifference: Int64 = 2
}
