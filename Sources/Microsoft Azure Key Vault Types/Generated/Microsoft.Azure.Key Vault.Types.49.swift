public import JSON
public import JSON_Macros

extension Microsoft.Azure.`Key Vault` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeyItem: Hashable, Sendable, JSON.Coded {
        public var kid: String?
        public var attributes: Microsoft.Azure.`Key Vault`.KeyAttributes?
        public var tags: [String: String]?
        public var managed: Bool?

        public init(kid: String? = nil, attributes: Microsoft.Azure.`Key Vault`.KeyAttributes? = nil, tags: [String: String]? = nil, managed: Bool? = nil) {
            self.kid = kid
            self.attributes = attributes
            self.tags = tags
            self.managed = managed
        }
    }
}
