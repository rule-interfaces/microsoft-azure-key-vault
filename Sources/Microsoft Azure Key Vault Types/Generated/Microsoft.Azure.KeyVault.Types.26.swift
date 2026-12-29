import Coder_Macros
public import JSON
public import JSON_Macros

extension Microsoft.Azure.KeyVault {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CertificatePolicy: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var keyProps: Microsoft.Azure.KeyVault.KeyProperties?
        public var secretProps: Microsoft.Azure.KeyVault.SecretProperties?
        public var x509Props: Microsoft.Azure.KeyVault.X509CertificateProperties?
        public var lifetimeActions: [Microsoft.Azure.KeyVault.LifetimeAction]?
        public var issuer: Microsoft.Azure.KeyVault.IssuerParameters?
        public var attributes: Microsoft.Azure.KeyVault.CertificateAttributes?
        @Named("platformManaged")
        public var platformManaged: Microsoft.Azure.KeyVault.PlatformManaged?

        public init(
            id: String? = nil,
            keyProps: Microsoft.Azure.KeyVault.KeyProperties? = nil,
            secretProps: Microsoft.Azure.KeyVault.SecretProperties? = nil,
            x509Props: Microsoft.Azure.KeyVault.X509CertificateProperties? = nil,
            lifetimeActions: [Microsoft.Azure.KeyVault.LifetimeAction]? = nil,
            issuer: Microsoft.Azure.KeyVault.IssuerParameters? = nil,
            attributes: Microsoft.Azure.KeyVault.CertificateAttributes? = nil,
            platformManaged: Microsoft.Azure.KeyVault.PlatformManaged? = nil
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
