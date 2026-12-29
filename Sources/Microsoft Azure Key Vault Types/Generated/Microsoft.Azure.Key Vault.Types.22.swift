public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Microsoft.Azure.`Key Vault` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RandomBytes: Hashable, Sendable, JSON.Coded {
        public var value: IETF.RFC.`4648`.Base64.URL.Unpadded

        public init(value: IETF.RFC.`4648`.Base64.URL.Unpadded) {
            self.value = value
        }
    }
}

extension Microsoft.Azure.`Key Vault`.RandomBytes: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "value": "hidden"
            ],
            displayStyle: .struct
        )
    }
}
