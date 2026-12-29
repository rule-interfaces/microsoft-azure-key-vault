import Coder_Macros
public import JSON
public import JSON_Macros

extension Microsoft.Azure.`Key Vault` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedSecretItem: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var attributes: Microsoft.Azure.`Key Vault`.SecretAttributes?
        public var tags: [String: String]?
        @Named("contentType")
        public var contentType: String?
        public var managed: Bool?
        @Named("recoveryId")
        public var recoveryId: String?
        @Named("scheduledPurgeDate")
        public var scheduledPurgeDate: Int64?
        @Named("deletedDate")
        public var deletedDate: Int64?

        public init(
            id: String? = nil,
            attributes: Microsoft.Azure.`Key Vault`.SecretAttributes? = nil,
            tags: [String: String]? = nil,
            contentType: String? = nil,
            managed: Bool? = nil,
            recoveryId: String? = nil,
            scheduledPurgeDate: Int64? = nil,
            deletedDate: Int64? = nil
        ) {
            self.id = id
            self.attributes = attributes
            self.tags = tags
            self.contentType = contentType
            self.managed = managed
            self.recoveryId = recoveryId
            self.scheduledPurgeDate = scheduledPurgeDate
            self.deletedDate = deletedDate
        }
    }
}
