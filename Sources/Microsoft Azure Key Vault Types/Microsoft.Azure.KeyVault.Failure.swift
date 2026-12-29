public import IETF_RFC_9110

extension Microsoft.Azure.KeyVault {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case refused(Microsoft.Azure.KeyVault.ErrorDetail?, IETF.RFC.`9110`.Status)
        case unreachable
        case unreadable
    }
}
