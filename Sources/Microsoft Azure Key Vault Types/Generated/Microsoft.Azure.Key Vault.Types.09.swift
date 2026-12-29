public import JSON
public import JSON_Macros

extension Microsoft.Azure.`Key Vault` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeyBundle: Hashable, Sendable, JSON.Coded {
        public var key: Microsoft.Azure.`Key Vault`.JsonWebKey?
        public var attributes: Microsoft.Azure.`Key Vault`.KeyAttributes?
        public var tags: [String: String]?
        public var managed: Bool?
        public var releasePolicy: Microsoft.Azure.`Key Vault`.KeyReleasePolicy?

        public init(
            key: Microsoft.Azure.`Key Vault`.JsonWebKey? = nil,
            attributes: Microsoft.Azure.`Key Vault`.KeyAttributes? = nil,
            tags: [String: String]? = nil,
            managed: Bool? = nil,
            releasePolicy: Microsoft.Azure.`Key Vault`.KeyReleasePolicy? = nil
        ) {
            self.key = key
            self.attributes = attributes
            self.tags = tags
            self.managed = managed
            self.releasePolicy = releasePolicy
        }
    }
}
