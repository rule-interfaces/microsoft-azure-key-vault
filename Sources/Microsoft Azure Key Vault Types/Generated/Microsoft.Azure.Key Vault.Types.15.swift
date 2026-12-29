import Coder_Macros
public import JSON
public import JSON_Macros

extension Microsoft.Azure.`Key Vault` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeyAttributes: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var nbf: Int64?
        public var exp: Int64?
        public var created: Int64?
        public var updated: Int64?
        @Named("recoverableDays")
        public var recoverableDays: Int32?
        @Named("recoveryLevel")
        public var recoveryLevel: Microsoft.Azure.`Key Vault`.KeyAttributes.RecoveryLevel?
        public var exportable: Bool?
        @Named("hsmPlatform")
        public var hsmPlatform: String?
        public var attestation: Microsoft.Azure.`Key Vault`.KeyAttestation?
        public var externalKey: Microsoft.Azure.`Key Vault`.ExternalKey?
        public var keySize: Int32?

        public init(
            enabled: Bool? = nil,
            nbf: Int64? = nil,
            exp: Int64? = nil,
            created: Int64? = nil,
            updated: Int64? = nil,
            recoverableDays: Int32? = nil,
            recoveryLevel: Microsoft.Azure.`Key Vault`.KeyAttributes.RecoveryLevel? = nil,
            exportable: Bool? = nil,
            hsmPlatform: String? = nil,
            attestation: Microsoft.Azure.`Key Vault`.KeyAttestation? = nil,
            externalKey: Microsoft.Azure.`Key Vault`.ExternalKey? = nil,
            keySize: Int32? = nil
        ) {
            self.enabled = enabled
            self.nbf = nbf
            self.exp = exp
            self.created = created
            self.updated = updated
            self.recoverableDays = recoverableDays
            self.recoveryLevel = recoveryLevel
            self.exportable = exportable
            self.hsmPlatform = hsmPlatform
            self.attestation = attestation
            self.externalKey = externalKey
            self.keySize = keySize
        }
    }
}

extension Microsoft.Azure.`Key Vault`.KeyAttributes.RecoveryLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Purgeable": .purgeable
            case "Recoverable+Purgeable": .recoverablePurgeable
            case "Recoverable": .recoverable
            case "Recoverable+ProtectedSubscription": .recoverableProtectedSubscription
            case "CustomizedRecoverable+Purgeable": .customizedRecoverablePurgeable
            case "CustomizedRecoverable": .customizedRecoverable
            case "CustomizedRecoverable+ProtectedSubscription": .customizedRecoverableProtectedSubscription
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .purgeable: "Purgeable"
        case .recoverablePurgeable: "Recoverable+Purgeable"
        case .recoverable: "Recoverable"
        case .recoverableProtectedSubscription: "Recoverable+ProtectedSubscription"
        case .customizedRecoverablePurgeable: "CustomizedRecoverable+Purgeable"
        case .customizedRecoverable: "CustomizedRecoverable"
        case .customizedRecoverableProtectedSubscription: "CustomizedRecoverable+ProtectedSubscription"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.`Key Vault`.KeyAttributes {
    public enum RecoveryLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case purgeable
        case recoverablePurgeable
        case recoverable
        case recoverableProtectedSubscription
        case customizedRecoverablePurgeable
        case customizedRecoverable
        case customizedRecoverableProtectedSubscription
        case other(String)
    }
}
