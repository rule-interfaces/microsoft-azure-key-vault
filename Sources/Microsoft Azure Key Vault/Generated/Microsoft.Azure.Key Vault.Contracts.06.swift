public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Microsoft_Azure_Key_Vault_Types

extension MicrosoftAzureKeyVaultContracts.API.Keys {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attestation: Attestation.Interface, Sendable {
        public protocol Interface {
            func get(keyName: String, keyVersion: String) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.KeyBundle
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Attestation: HTTP.Interface {}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Attestation.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "keys"
        \.keyName
        \.keyVersion
        "attestation"
        HTTP.Query.Pair("api-version", "2026-04-01")
    }
}
