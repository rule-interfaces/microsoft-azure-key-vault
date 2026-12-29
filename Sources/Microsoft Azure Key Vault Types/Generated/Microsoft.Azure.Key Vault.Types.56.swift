public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Microsoft.Azure.`Key Vault` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CertificateItem: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var attributes: Microsoft.Azure.`Key Vault`.CertificateAttributes?
        public var tags: [String: String]?
        public var x5t: IETF.RFC.`4648`.Base64.URL.Unpadded?

        public init(id: String? = nil, attributes: Microsoft.Azure.`Key Vault`.CertificateAttributes? = nil, tags: [String: String]? = nil, x5t: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil) {
            self.id = id
            self.attributes = attributes
            self.tags = tags
            self.x5t = x5t
        }
    }
}
