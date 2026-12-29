public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Microsoft_Azure_Key_Vault_Types

extension MicrosoftAzureKeyVaultContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RandomBytes: RandomBytes.Interface, Sendable {
        public protocol Interface {
            func create(_ request: MicrosoftAzureKeyVaultContracts.API.RandomBytes.Request.Create) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.RandomBytes
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.RandomBytes: HTTP.Interface {}

extension MicrosoftAzureKeyVaultContracts.API.RandomBytes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rng"
        HTTP.Query.Pair("api-version", "2026-04-01")
        HTTP.Body.json(MicrosoftAzureKeyVaultContracts.API.RandomBytes.Request.Create.self)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.RandomBytes {
    public enum Request {}
}

extension MicrosoftAzureKeyVaultContracts.API.RandomBytes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var count: Int32

        public init(count: Int32) {
            self.count = count
        }
    }
}
