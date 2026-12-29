public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Microsoft.Azure.`Key Vault` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeyOperationResult: Hashable, Sendable, JSON.Coded {
        public var kid: String?
        public var value: IETF.RFC.`4648`.Base64.URL.Unpadded?
        public var iv: IETF.RFC.`4648`.Base64.URL.Unpadded?
        public var tag: IETF.RFC.`4648`.Base64.URL.Unpadded?
        public var aad: IETF.RFC.`4648`.Base64.URL.Unpadded?

        public init(
            kid: String? = nil,
            value: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil,
            iv: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil,
            tag: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil,
            aad: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil
        ) {
            self.kid = kid
            self.value = value
            self.iv = iv
            self.tag = tag
            self.aad = aad
        }
    }
}

extension Microsoft.Azure.`Key Vault`.KeyOperationResult: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "kid": kid as Any,
                "value": value.map { _ in "hidden" } as Any,
                "iv": iv as Any,
                "tag": tag as Any,
                "aad": aad as Any,
            ],
            displayStyle: .struct
        )
    }
}
