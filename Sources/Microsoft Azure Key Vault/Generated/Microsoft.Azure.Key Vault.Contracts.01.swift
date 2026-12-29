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
    public struct DeletedSecrets: DeletedSecrets.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: MicrosoftAzureKeyVaultContracts.API.DeletedSecrets.Request.ListQuery
            ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.DeletedSecretListResult
            func get(secretName: String) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.DeletedSecretBundle
            func delete(secretName: String) async throws(Microsoft.Azure.`Key Vault`.Failure)
            func recover(secretName: String) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.SecretBundle
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.DeletedSecrets: HTTP.Interface {}

extension MicrosoftAzureKeyVaultContracts.API.DeletedSecrets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "deletedsecrets"
        HTTP.Query.Pair("api-version", "2026-04-01")
        HTTP.Query.form(MicrosoftAzureKeyVaultContracts.API.DeletedSecrets.Request.ListQuery.self)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.DeletedSecrets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "deletedsecrets"
        \.secretName
        HTTP.Query.Pair("api-version", "2026-04-01")
    }
}

extension MicrosoftAzureKeyVaultContracts.API.DeletedSecrets.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "deletedsecrets"
        \.secretName
        HTTP.Query.Pair("api-version", "2026-04-01")
    }
}

extension MicrosoftAzureKeyVaultContracts.API.DeletedSecrets.Recover: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "deletedsecrets"
        \.secretName
        "recover"
        HTTP.Query.Pair("api-version", "2026-04-01")
    }
}

extension MicrosoftAzureKeyVaultContracts.API.DeletedSecrets {
    public enum Request {}
}

extension MicrosoftAzureKeyVaultContracts.API.DeletedSecrets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var maxresults: Int32?

        public init(maxresults: Int32? = nil) {
            self.maxresults = maxresults
        }
    }
}
