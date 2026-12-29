public import JSON
public import JSON_Macros

extension Microsoft.Azure.`Key Vault` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuerAttributes: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var created: Int64?
        public var updated: Int64?

        public init(enabled: Bool? = nil, created: Int64? = nil, updated: Int64? = nil) {
            self.enabled = enabled
            self.created = created
            self.updated = updated
        }
    }
}
