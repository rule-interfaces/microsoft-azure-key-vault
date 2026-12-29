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

extension MicrosoftAzureKeyVaultContracts.API.Certificates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            func list(
                certificateName: String,
                _ query: MicrosoftAzureKeyVaultContracts.API.Certificates.Versions.Request.ListQuery
            ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.CertificateListResult
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Versions: HTTP.Interface {}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Versions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("certificates/issuers/{}")
        "certificates"
        \.certificateName
        "versions"
        HTTP.Query.Pair("api-version", "2026-04-01")
        HTTP.Query.form(MicrosoftAzureKeyVaultContracts.API.Certificates.Versions.Request.ListQuery.self)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Versions {
    public enum Request {}
}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Versions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var maxresults: Int32?

        public init(maxresults: Int32? = nil) {
            self.maxresults = maxresults
        }
    }
}
