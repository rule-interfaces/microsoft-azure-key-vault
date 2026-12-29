public import JSON
public import JSON_Macros

extension Microsoft.Azure.`Key Vault` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeyProperties: Hashable, Sendable, JSON.Coded {
        public var exportable: Bool?
        public var kty: Microsoft.Azure.`Key Vault`.KeyProperties.Kty?
        public var keySize: Int32?
        public var reuseKey: Bool?
        public var crv: Microsoft.Azure.`Key Vault`.KeyProperties.Crv?

        public init(
            exportable: Bool? = nil,
            kty: Microsoft.Azure.`Key Vault`.KeyProperties.Kty? = nil,
            keySize: Int32? = nil,
            reuseKey: Bool? = nil,
            crv: Microsoft.Azure.`Key Vault`.KeyProperties.Crv? = nil
        ) {
            self.exportable = exportable
            self.kty = kty
            self.keySize = keySize
            self.reuseKey = reuseKey
            self.crv = crv
        }
    }
}

extension Microsoft.Azure.`Key Vault`.KeyProperties.Kty {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EC": .ec
            case "EC-HSM": .ecHsm
            case "RSA": .rsa
            case "RSA-HSM": .rsaHsm
            case "oct": .oct
            case "oct-HSM": .octHsm
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ec: "EC"
        case .ecHsm: "EC-HSM"
        case .rsa: "RSA"
        case .rsaHsm: "RSA-HSM"
        case .oct: "oct"
        case .octHsm: "oct-HSM"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.`Key Vault`.KeyProperties.Crv {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "P-256": .p256
            case "P-384": .p384
            case "P-521": .p521
            case "P-256K": .p256K
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .p256: "P-256"
        case .p384: "P-384"
        case .p521: "P-521"
        case .p256K: "P-256K"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.`Key Vault`.KeyProperties {
    public enum Kty: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ec
        case ecHsm
        case rsa
        case rsaHsm
        case oct
        case octHsm
        case other(String)
    }
}

extension Microsoft.Azure.`Key Vault`.KeyProperties {
    public enum Crv: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case p256
        case p384
        case p521
        case p256K
        case other(String)
    }
}
