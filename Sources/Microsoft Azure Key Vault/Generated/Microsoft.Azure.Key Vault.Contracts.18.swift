public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_4648
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros
public import Microsoft_Azure_Key_Vault_Types

extension MicrosoftAzureKeyVaultContracts.API.Certificates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Restore: Restore.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: MicrosoftAzureKeyVaultContracts.API.Certificates.Restore.Request.Create
            ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.CertificateBundle
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Restore: HTTP.Interface {}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Restore.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "certificates/restore"
        HTTP.Query.Pair("api-version", "2026-04-01")
        HTTP.Body.json(MicrosoftAzureKeyVaultContracts.API.Certificates.Restore.Request.Create.self)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Restore {
    public enum Request {}
}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Restore.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var value: IETF.RFC.`4648`.Base64.URL.Unpadded

        public init(value: IETF.RFC.`4648`.Base64.URL.Unpadded) {
            self.value = value
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Restore.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "value": "hidden"
            ],
            displayStyle: .struct
        )
    }
}
