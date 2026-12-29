import Coder_Macros
public import JSON
public import JSON_Macros

extension Microsoft.Azure.KeyVault {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedKeyBundle: Hashable, Sendable, JSON.Coded {
        public var key: Microsoft.Azure.KeyVault.JsonWebKey?
        public var attributes: Microsoft.Azure.KeyVault.KeyAttributes?
        public var tags: [String: String]?
        public var managed: Bool?
        public var releasePolicy: Microsoft.Azure.KeyVault.KeyReleasePolicy?
        @Named("recoveryId")
        public var recoveryId: String?
        @Named("scheduledPurgeDate")
        public var scheduledPurgeDate: Int64?
        @Named("deletedDate")
        public var deletedDate: Int64?

        public init(
            key: Microsoft.Azure.KeyVault.JsonWebKey? = nil,
            attributes: Microsoft.Azure.KeyVault.KeyAttributes? = nil,
            tags: [String: String]? = nil,
            managed: Bool? = nil,
            releasePolicy: Microsoft.Azure.KeyVault.KeyReleasePolicy? = nil,
            recoveryId: String? = nil,
            scheduledPurgeDate: Int64? = nil,
            deletedDate: Int64? = nil
        ) {
            self.key = key
            self.attributes = attributes
            self.tags = tags
            self.managed = managed
            self.releasePolicy = releasePolicy
            self.recoveryId = recoveryId
            self.scheduledPurgeDate = scheduledPurgeDate
            self.deletedDate = deletedDate
        }
    }
}
