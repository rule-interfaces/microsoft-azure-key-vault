import Coder_Macros
public import JSON
public import JSON_Macros

extension Microsoft.Azure.`Key Vault` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedSecretBundle: Hashable, Sendable, JSON.Coded {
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
        @Named("recoveryId")
        public var recoveryId: String?
        @Named("scheduledPurgeDate")
        public var scheduledPurgeDate: Int64?
        @Named("deletedDate")
        public var deletedDate: Int64?

        public init(
            value: String? = nil,
            id: String? = nil,
            contentType: String? = nil,
            attributes: Microsoft.Azure.`Key Vault`.SecretAttributes? = nil,
            tags: [String: String]? = nil,
            kid: String? = nil,
            managed: Bool? = nil,
            previousVersion: String? = nil,
            recoveryId: String? = nil,
            scheduledPurgeDate: Int64? = nil,
            deletedDate: Int64? = nil
        ) {
            self.value = value
            self.id = id
            self.contentType = contentType
            self.attributes = attributes
            self.tags = tags
            self.kid = kid
            self.managed = managed
            self.previousVersion = previousVersion
            self.recoveryId = recoveryId
            self.scheduledPurgeDate = scheduledPurgeDate
            self.deletedDate = deletedDate
        }
    }
}

extension Microsoft.Azure.`Key Vault`.DeletedSecretBundle: Swift.CustomReflectable {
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
                "recoveryId": recoveryId as Any,
                "scheduledPurgeDate": scheduledPurgeDate as Any,
                "deletedDate": deletedDate as Any,
            ],
            displayStyle: .struct
        )
    }
}
