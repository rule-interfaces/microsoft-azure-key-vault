import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Microsoft.Azure.`Key Vault` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedCertificateItem: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var attributes: Microsoft.Azure.`Key Vault`.CertificateAttributes?
        public var tags: [String: String]?
        public var x5t: IETF.RFC.`4648`.Base64.URL.Unpadded?
        @Named("recoveryId")
        public var recoveryId: String?
        @Named("scheduledPurgeDate")
        public var scheduledPurgeDate: Int64?
        @Named("deletedDate")
        public var deletedDate: Int64?

        public init(
            id: String? = nil,
            attributes: Microsoft.Azure.`Key Vault`.CertificateAttributes? = nil,
            tags: [String: String]? = nil,
            x5t: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil,
            recoveryId: String? = nil,
            scheduledPurgeDate: Int64? = nil,
            deletedDate: Int64? = nil
        ) {
            self.id = id
            self.attributes = attributes
            self.tags = tags
            self.x5t = x5t
            self.recoveryId = recoveryId
            self.scheduledPurgeDate = scheduledPurgeDate
            self.deletedDate = deletedDate
        }
    }
}
