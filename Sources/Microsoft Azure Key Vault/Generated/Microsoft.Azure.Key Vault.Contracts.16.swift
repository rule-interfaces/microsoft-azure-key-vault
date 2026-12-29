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
    public struct Contacts: Contacts.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.Contacts
            func set(_ request: MicrosoftAzureKeyVaultContracts.API.Certificates.Contacts.Request.Set) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.Contacts
            func delete() async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.Contacts
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Contacts: HTTP.Interface {}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Contacts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "certificates/contacts"
        HTTP.Query.Pair("api-version", "2026-04-01")
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Contacts.Set: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "certificates/contacts"
        HTTP.Query.Pair("api-version", "2026-04-01")
        HTTP.Body.json(MicrosoftAzureKeyVaultContracts.API.Certificates.Contacts.Request.Set.self)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Contacts.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "certificates/contacts"
        HTTP.Query.Pair("api-version", "2026-04-01")
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Contacts {
    public enum Request {}
}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Contacts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Set: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var contacts: [Microsoft.Azure.`Key Vault`.Contact]?

        public init(id: String? = nil, contacts: [Microsoft.Azure.`Key Vault`.Contact]? = nil) {
            self.id = id
            self.contacts = contacts
        }
    }
}
