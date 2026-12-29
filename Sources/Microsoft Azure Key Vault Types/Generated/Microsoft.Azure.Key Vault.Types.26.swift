import Coder_Macros
public import JSON
public import JSON_Macros

extension Microsoft.Azure.`Key Vault` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CertificatePolicy: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var keyProps: Microsoft.Azure.`Key Vault`.KeyProperties?
        public var secretProps: Microsoft.Azure.`Key Vault`.SecretProperties?
        public var x509Props: Microsoft.Azure.`Key Vault`.X509CertificateProperties?
        public var lifetimeActions: [Microsoft.Azure.`Key Vault`.LifetimeAction]?
        public var issuer: Microsoft.Azure.`Key Vault`.IssuerParameters?
        public var attributes: Microsoft.Azure.`Key Vault`.CertificateAttributes?
        @Named("platformManaged")
        public var platformManaged: Microsoft.Azure.`Key Vault`.PlatformManaged?

        public init(
            id: String? = nil,
            keyProps: Microsoft.Azure.`Key Vault`.KeyProperties? = nil,
            secretProps: Microsoft.Azure.`Key Vault`.SecretProperties? = nil,
            x509Props: Microsoft.Azure.`Key Vault`.X509CertificateProperties? = nil,
            lifetimeActions: [Microsoft.Azure.`Key Vault`.LifetimeAction]? = nil,
            issuer: Microsoft.Azure.`Key Vault`.IssuerParameters? = nil,
            attributes: Microsoft.Azure.`Key Vault`.CertificateAttributes? = nil,
            platformManaged: Microsoft.Azure.`Key Vault`.PlatformManaged? = nil
        ) {
            self.id = id
            self.keyProps = keyProps
            self.secretProps = secretProps
            self.x509Props = x509Props
            self.lifetimeActions = lifetimeActions
            self.issuer = issuer
            self.attributes = attributes
            self.platformManaged = platformManaged
        }
    }
}
