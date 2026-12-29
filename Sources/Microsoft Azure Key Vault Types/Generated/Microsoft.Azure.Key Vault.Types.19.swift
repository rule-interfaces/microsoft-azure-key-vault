public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Microsoft.Azure.`Key Vault` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecureKeyOperationResult: Hashable, Sendable, JSON.Coded {
        public var kid: String
        public var alg: Microsoft.Azure.`Key Vault`.SecureKeyOperationResult.Alg
        public var value: IETF.RFC.`4648`.Base64.URL.Unpadded

        public init(kid: String, alg: Microsoft.Azure.`Key Vault`.SecureKeyOperationResult.Alg, value: IETF.RFC.`4648`.Base64.URL.Unpadded) {
            self.kid = kid
            self.alg = alg
            self.value = value
        }
    }
}

extension Microsoft.Azure.`Key Vault`.SecureKeyOperationResult.Alg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RSA-OAEP-256": .rsaOaep256
            case "A128KW": .a128kw
            case "A192KW": .a192kw
            case "A256KW": .a256kw
            case "A128KWPAD": .a128kwpad
            case "A192KWPAD": .a192kwpad
            case "A256KWPAD": .a256kwpad
            case "CKM_AES_KEY_WRAP": .ckmAesKeyWrap
            case "CKM_AES_KEY_WRAP_PAD": .ckmAesKeyWrapPad
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rsaOaep256: "RSA-OAEP-256"
        case .a128kw: "A128KW"
        case .a192kw: "A192KW"
        case .a256kw: "A256KW"
        case .a128kwpad: "A128KWPAD"
        case .a192kwpad: "A192KWPAD"
        case .a256kwpad: "A256KWPAD"
        case .ckmAesKeyWrap: "CKM_AES_KEY_WRAP"
        case .ckmAesKeyWrapPad: "CKM_AES_KEY_WRAP_PAD"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.`Key Vault`.SecureKeyOperationResult {
    public enum Alg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rsaOaep256
        case a128kw
        case a192kw
        case a256kw
        case a128kwpad
        case a192kwpad
        case a256kwpad
        case ckmAesKeyWrap
        case ckmAesKeyWrapPad
        case other(String)
    }
}

extension Microsoft.Azure.`Key Vault`.SecureKeyOperationResult: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "kid": kid as Any,
                "alg": alg as Any,
                "value": "hidden",
            ],
            displayStyle: .struct
        )
    }
}
