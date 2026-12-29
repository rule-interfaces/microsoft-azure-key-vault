import Coder_Macros
public import JSON
public import JSON_Macros

extension Microsoft.Azure.`Key Vault` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedKeyItem: Hashable, Sendable, JSON.Coded {
        public var kid: String?
        public var attributes: Microsoft.Azure.`Key Vault`.KeyAttributes?
        public var tags: [String: String]?
        public var managed: Bool?
        @Named("recoveryId")
        public var recoveryId: String?
        @Named("scheduledPurgeDate")
        public var scheduledPurgeDate: Int64?
        @Named("deletedDate")
        public var deletedDate: Int64?

        public init(
            kid: String? = nil,
            attributes: Microsoft.Azure.`Key Vault`.KeyAttributes? = nil,
            tags: [String: String]? = nil,
            managed: Bool? = nil,
            recoveryId: String? = nil,
            scheduledPurgeDate: Int64? = nil,
            deletedDate: Int64? = nil
        ) {
            self.kid = kid
            self.attributes = attributes
            self.tags = tags
            self.managed = managed
            self.recoveryId = recoveryId
            self.scheduledPurgeDate = scheduledPurgeDate
            self.deletedDate = deletedDate
        }
    }
}
