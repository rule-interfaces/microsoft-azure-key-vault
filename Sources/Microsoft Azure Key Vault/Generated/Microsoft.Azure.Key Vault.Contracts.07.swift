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

extension MicrosoftAzureKeyVaultContracts.API.Keys {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RotationPolicy: RotationPolicy.Interface, Sendable {
        public protocol Interface {
            func get(keyName: String) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.KeyRotationPolicy
            func set(
                keyName: String,
                _ request: MicrosoftAzureKeyVaultContracts.API.Keys.RotationPolicy.Request.Set
            ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.KeyRotationPolicy
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.RotationPolicy: HTTP.Interface {}

extension MicrosoftAzureKeyVaultContracts.API.Keys.RotationPolicy.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "keys"
        \.keyName
        "rotationpolicy"
        HTTP.Query.Pair("api-version", "2026-04-01")
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.RotationPolicy.Set: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "keys"
        \.keyName
        "rotationpolicy"
        HTTP.Query.Pair("api-version", "2026-04-01")
        HTTP.Body.json(MicrosoftAzureKeyVaultContracts.API.Keys.RotationPolicy.Request.Set.self)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.RotationPolicy {
    public enum Request {}
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.RotationPolicy.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Set: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("lifetimeActions")
        public var lifetimeActions: [Microsoft.Azure.`Key Vault`.LifetimeActions]?
        public var attributes: Microsoft.Azure.`Key Vault`.KeyRotationPolicyAttributes?

        public init(id: String? = nil, lifetimeActions: [Microsoft.Azure.`Key Vault`.LifetimeActions]? = nil, attributes: Microsoft.Azure.`Key Vault`.KeyRotationPolicyAttributes? = nil) {
            self.id = id
            self.lifetimeActions = lifetimeActions
            self.attributes = attributes
        }
    }
}
