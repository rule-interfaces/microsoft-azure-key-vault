import Coder_Macros
public import JSON
public import JSON_Macros

extension Microsoft.Azure.`Key Vault` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretBundle: Hashable, Sendable, JSON.Coded {
        public var value: String?
        public var id: String?
        @Named("contentType")
        public var contentType: String?
        public var attributes: Microsoft.Azure.`Key Vault`.SecretAttributes?
        public var tags: [String: String]?
        public var kid: String?
        public var managed: Bool?
        @Named("previousVersion")
        public var previousVersion: String?

        public init(
            value: String? = nil,
            id: String? = nil,
            contentType: String? = nil,
            attributes: Microsoft.Azure.`Key Vault`.SecretAttributes? = nil,
            tags: [String: String]? = nil,
            kid: String? = nil,
            managed: Bool? = nil,
            previousVersion: String? = nil
        ) {
            self.value = value
            self.id = id
            self.contentType = contentType
            self.attributes = attributes
            self.tags = tags
            self.kid = kid
            self.managed = managed
            self.previousVersion = previousVersion
        }
    }
}

extension Microsoft.Azure.`Key Vault`.SecretBundle: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "value": value.map { _ in "hidden" } as Any,
                "id": id as Any,
                "contentType": contentType as Any,
                "attributes": attributes as Any,
                "tags": tags as Any,
                "kid": kid as Any,
                "managed": managed as Any,
                "previousVersion": previousVersion as Any,
            ],
            displayStyle: .struct
        )
    }
}
