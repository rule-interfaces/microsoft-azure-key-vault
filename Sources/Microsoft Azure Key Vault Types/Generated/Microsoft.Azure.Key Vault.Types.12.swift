import Coder_Macros
public import JSON
public import JSON_Macros

extension Microsoft.Azure.`Key Vault` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeyRotationPolicyAttributes: Hashable, Sendable, JSON.Coded {
        @Named("expiryTime")
        public var expiryTime: String?
        public var created: Int64?
        public var updated: Int64?

        public init(expiryTime: String? = nil, created: Int64? = nil, updated: Int64? = nil) {
            self.expiryTime = expiryTime
            self.created = created
            self.updated = updated
        }
    }
}
