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
    public struct Pending: Pending.Interface, Sendable {
        public protocol Interface {
            var merge: MicrosoftAzureKeyVaultContracts.API.Certificates.Pending.Merge { get }
            func get(certificateName: String) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.CertificateOperation
            func update(
                certificateName: String,
                _ request: MicrosoftAzureKeyVaultContracts.API.Certificates.Pending.Request.Update
            ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.CertificateOperation
            func delete(certificateName: String) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.CertificateOperation
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Pending: HTTP.Interface {}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Pending.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("certificates/issuers/{}")
        "certificates"
        \.certificateName
        "pending"
        HTTP.Query.Pair("api-version", "2026-04-01")
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Pending.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        HTTP.Segments.Except("certificates/issuers/{}")
        "certificates"
        \.certificateName
        "pending"
        HTTP.Query.Pair("api-version", "2026-04-01")
        HTTP.Body.json(MicrosoftAzureKeyVaultContracts.API.Certificates.Pending.Request.Update.self)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Pending.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("certificates/issuers/{}")
        "certificates"
        \.certificateName
        "pending"
        HTTP.Query.Pair("api-version", "2026-04-01")
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Pending {
    public enum Request {}
}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Pending.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var cancellationRequested: Bool

        public init(cancellationRequested: Bool) {
            self.cancellationRequested = cancellationRequested
        }
    }
}
