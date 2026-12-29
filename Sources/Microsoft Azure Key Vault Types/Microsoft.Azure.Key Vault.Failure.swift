public import IETF_RFC_9110

extension Microsoft.Azure.`Key Vault` {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case refused(Microsoft.Azure.`Key Vault`.ErrorDetail?, IETF.RFC.`9110`.Status)
        case unreachable
        case unreadable
    }
}
