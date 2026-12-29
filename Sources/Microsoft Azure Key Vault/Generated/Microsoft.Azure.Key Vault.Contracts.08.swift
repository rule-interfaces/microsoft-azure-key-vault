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

extension MicrosoftAzureKeyVaultContracts.API.Keys {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            func list(
                keyName: String,
                _ query: MicrosoftAzureKeyVaultContracts.API.Keys.Versions.Request.ListQuery
            ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.KeyListResult
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Versions: HTTP.Interface {}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Versions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "keys"
        \.keyName
        "versions"
        HTTP.Query.Pair("api-version", "2026-04-01")
        HTTP.Query.form(MicrosoftAzureKeyVaultContracts.API.Keys.Versions.Request.ListQuery.self)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Versions {
    public enum Request {}
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Versions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var maxresults: Int32?

        public init(maxresults: Int32? = nil) {
            self.maxresults = maxresults
        }
    }
}
