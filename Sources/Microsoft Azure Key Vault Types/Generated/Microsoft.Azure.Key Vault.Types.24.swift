import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Microsoft.Azure.`Key Vault` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CertificateBundle: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var kid: String?
        public var sid: String?
        public var x5t: IETF.RFC.`4648`.Base64.URL.Unpadded?
        public var policy: Microsoft.Azure.`Key Vault`.CertificatePolicy?
        public var cer: IETF.RFC.`4648`.Base64.Bytes?
        @Named("contentType")
        public var contentType: String?
        public var attributes: Microsoft.Azure.`Key Vault`.CertificateAttributes?
        public var tags: [String: String]?
        @Named("preserveCertOrder")
        public var preserveCertOrder: Bool?

        public init(
            id: String? = nil,
            kid: String? = nil,
            sid: String? = nil,
            x5t: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil,
            policy: Microsoft.Azure.`Key Vault`.CertificatePolicy? = nil,
            cer: IETF.RFC.`4648`.Base64.Bytes? = nil,
            contentType: String? = nil,
            attributes: Microsoft.Azure.`Key Vault`.CertificateAttributes? = nil,
            tags: [String: String]? = nil,
            preserveCertOrder: Bool? = nil
        ) {
            self.id = id
            self.kid = kid
            self.sid = sid
            self.x5t = x5t
            self.policy = policy
            self.cer = cer
            self.contentType = contentType
            self.attributes = attributes
            self.tags = tags
            self.preserveCertOrder = preserveCertOrder
        }
    }
}
