import SwiftUI

// Rounds an imputed float value to the nearest hundreth and returns.
func FloatRound(_ item: Float) -> Float {
    return round(item * 1000) / 1000
}
