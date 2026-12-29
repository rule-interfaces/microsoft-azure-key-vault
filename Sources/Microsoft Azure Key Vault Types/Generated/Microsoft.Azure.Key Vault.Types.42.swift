public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Microsoft.Azure.`Key Vault` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BackupCertificateResult: Hashable, Sendable, JSON.Coded {
        public var value: IETF.RFC.`4648`.Base64.URL.Unpadded?

        public init(value: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil) {
            self.value = value
        }
    }
}

extension Microsoft.Azure.`Key Vault`.BackupCertificateResult: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "value": value.map { _ in "hidden" } as Any
            ],
            displayStyle: .struct
        )
    }
}
