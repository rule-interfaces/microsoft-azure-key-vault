import Coder_Macros
public import JSON
public import JSON_Macros

extension Microsoft.Azure.`Key Vault` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretItem: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var attributes: Microsoft.Azure.`Key Vault`.SecretAttributes?
        public var tags: [String: String]?
        @Named("contentType")
        public var contentType: String?
        public var managed: Bool?

        public init(id: String? = nil, attributes: Microsoft.Azure.`Key Vault`.SecretAttributes? = nil, tags: [String: String]? = nil, contentType: String? = nil, managed: Bool? = nil) {
            self.id = id
            self.attributes = attributes
            self.tags = tags
            self.contentType = contentType
            self.managed = managed
        }
    }
}
