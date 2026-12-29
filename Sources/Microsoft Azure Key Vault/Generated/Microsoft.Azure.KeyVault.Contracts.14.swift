import Coder_Macros
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Microsoft_Azure_Key_Vault_Types

extension MicrosoftAzureKeyVaultContracts.API.Certificates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Policy: Policy.Interface, Sendable {
        public protocol Interface {
            func get(certificateName: String) async throws(Microsoft.Azure.KeyVault.Failure) -> Microsoft.Azure.KeyVault.CertificatePolicy
            func update(
                certificateName: String,
                _ request: MicrosoftAzureKeyVaultContracts.API.Certificates.Policy.Request.Update
            ) async throws(Microsoft.Azure.KeyVault.Failure) -> Microsoft.Azure.KeyVault.CertificatePolicy
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Policy: HTTP.Interface {}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Policy.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("certificates/issuers/{}")
        "certificates"
        \.certificateName
        "policy"
        HTTP.Query.Pair("api-version", "2026-04-01")
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Policy.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        HTTP.Segments.Except("certificates/issuers/{}")
        "certificates"
        \.certificateName
        "policy"
        HTTP.Query.Pair("api-version", "2026-04-01")
        HTTP.Body.json(MicrosoftAzureKeyVaultContracts.API.Certificates.Policy.Request.Update.self)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Policy {
    public enum Request {}
}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Policy.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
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
