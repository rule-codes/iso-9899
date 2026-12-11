extension ISO.`9899`.Stdio {

    @frozen public enum Stream: Sendable, Equatable {
        case output
        case error
    }
}
