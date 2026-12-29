public import JSON
public import JSON_Macros

extension Microsoft.Azure.`Key Vault` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct X509CertificateProperties: Hashable, Sendable, JSON.Coded {
        public var subject: String?
        public var ekus: [String]?
        public var sans: Microsoft.Azure.`Key Vault`.SubjectAlternativeNames?
        public var keyUsage: [Microsoft.Azure.`Key Vault`.X509CertificateProperties.KeyUsage]?
        public var validityMonths: Int32?

        public init(
            subject: String? = nil,
            ekus: [String]? = nil,
            sans: Microsoft.Azure.`Key Vault`.SubjectAlternativeNames? = nil,
            keyUsage: [Microsoft.Azure.`Key Vault`.X509CertificateProperties.KeyUsage]? = nil,
            validityMonths: Int32? = nil
        ) {
            self.subject = subject
            self.ekus = ekus
            self.sans = sans
            self.keyUsage = keyUsage
            self.validityMonths = validityMonths
        }
    }
}

extension Microsoft.Azure.`Key Vault`.X509CertificateProperties.KeyUsage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "digitalSignature": .digitalSignature
            case "nonRepudiation": .nonRepudiation
            case "keyEncipherment": .keyEncipherment
            case "dataEncipherment": .dataEncipherment
            case "keyAgreement": .keyAgreement
            case "keyCertSign": .keyCertSign
            case "cRLSign": .cRlSign
            case "encipherOnly": .encipherOnly
            case "decipherOnly": .decipherOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .digitalSignature: "digitalSignature"
        case .nonRepudiation: "nonRepudiation"
        case .keyEncipherment: "keyEncipherment"
        case .dataEncipherment: "dataEncipherment"
        case .keyAgreement: "keyAgreement"
        case .keyCertSign: "keyCertSign"
        case .cRlSign: "cRLSign"
        case .encipherOnly: "encipherOnly"
        case .decipherOnly: "decipherOnly"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.`Key Vault`.X509CertificateProperties {
    public enum KeyUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case digitalSignature
        case nonRepudiation
        case keyEncipherment
        case dataEncipherment
        case keyAgreement
        case keyCertSign
        case cRlSign
        case encipherOnly
        case decipherOnly
        case other(String)
    }
}
