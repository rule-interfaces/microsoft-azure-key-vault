public import JSON
public import JSON_Macros

extension Microsoft.Azure.KeyVault {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeyBundle: Hashable, Sendable, JSON.Coded {
        public var key: Microsoft.Azure.KeyVault.JsonWebKey?
        public var attributes: Microsoft.Azure.KeyVault.KeyAttributes?
        public var tags: [String: String]?
        public var managed: Bool?
        public var releasePolicy: Microsoft.Azure.KeyVault.KeyReleasePolicy?

        public init(
            key: Microsoft.Azure.KeyVault.JsonWebKey? = nil,
            attributes: Microsoft.Azure.KeyVault.KeyAttributes? = nil,
            tags: [String: String]? = nil,
            managed: Bool? = nil,
            releasePolicy: Microsoft.Azure.KeyVault.KeyReleasePolicy? = nil
        ) {
            self.key = key
            self.attributes = attributes
            self.tags = tags
            self.managed = managed
            self.releasePolicy = releasePolicy
        }
    }
}
