import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Microsoft.Azure.`Key Vault` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeyReleasePolicy: Hashable, Sendable, JSON.Coded {
        @Named("contentType")
        public var contentType: String?
        public var immutable: Bool?
        public var data: IETF.RFC.`4648`.Base64.URL.Unpadded?

        public init(contentType: String? = nil, immutable: Bool? = nil, data: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil) {
            self.contentType = contentType
            self.immutable = immutable
            self.data = data
        }
    }
}
