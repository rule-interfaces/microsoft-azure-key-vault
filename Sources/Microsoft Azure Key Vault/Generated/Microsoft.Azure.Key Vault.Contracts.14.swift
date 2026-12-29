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
            func get(certificateName: String) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.CertificatePolicy
            func update(
                certificateName: String,
                _ request: MicrosoftAzureKeyVaultContracts.API.Certificates.Policy.Request.Update
            ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.CertificatePolicy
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
