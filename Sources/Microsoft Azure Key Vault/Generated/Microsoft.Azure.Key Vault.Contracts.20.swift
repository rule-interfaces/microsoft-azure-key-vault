import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Microsoft_Azure_Key_Vault_Types

extension MicrosoftAzureKeyVaultContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DeletedCertificates: DeletedCertificates.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: MicrosoftAzureKeyVaultContracts.API.DeletedCertificates.Request.ListQuery
            ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.DeletedCertificateListResult
            func get(certificateName: String) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.DeletedCertificateBundle
            func delete(certificateName: String) async throws(Microsoft.Azure.`Key Vault`.Failure)
            func recover(certificateName: String) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.CertificateBundle
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.DeletedCertificates: HTTP.Interface {}

extension MicrosoftAzureKeyVaultContracts.API.DeletedCertificates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "deletedcertificates"
        HTTP.Query.Pair("api-version", "2026-04-01")
        HTTP.Query.form(MicrosoftAzureKeyVaultContracts.API.DeletedCertificates.Request.ListQuery.self)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.DeletedCertificates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "deletedcertificates"
        \.certificateName
        HTTP.Query.Pair("api-version", "2026-04-01")
    }
}

extension MicrosoftAzureKeyVaultContracts.API.DeletedCertificates.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "deletedcertificates"
        \.certificateName
        HTTP.Query.Pair("api-version", "2026-04-01")
    }
}

extension MicrosoftAzureKeyVaultContracts.API.DeletedCertificates.Recover: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "deletedcertificates"
        \.certificateName
        "recover"
        HTTP.Query.Pair("api-version", "2026-04-01")
    }
}

extension MicrosoftAzureKeyVaultContracts.API.DeletedCertificates {
    public enum Request {}
}

extension MicrosoftAzureKeyVaultContracts.API.DeletedCertificates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var maxresults: Int32?
        @Named("includePending")
        public var includePending: Bool?

        public init(maxresults: Int32? = nil, includePending: Bool? = nil) {
            self.maxresults = maxresults
            self.includePending = includePending
        }
    }
}
