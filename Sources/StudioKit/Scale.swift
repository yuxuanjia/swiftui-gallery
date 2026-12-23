public enum Scale {
    public static func unit(_ x: Double) -> Double {
        x.isFinite ? min(1, max(0, x)) : 0
    }

    public static func index(at fraction: Double, count: Int) -> Int? {
        guard count > 0 else { return nil }
        return min(count - 1, Int((unit(fraction) * Double(count)).rounded(.down)))
    }

    public static func time(_ seconds: Double) -> String {
        let total = Int(min(86400, max(0, seconds.isFinite ? seconds : 0)))
        return "\(total / 60):" + (total % 60 < 10 ? "0" : "") + String(total % 60)
    }
}
