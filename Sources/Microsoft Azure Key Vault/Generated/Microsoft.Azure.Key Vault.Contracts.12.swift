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

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Pending {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Merge: Merge.Interface, Sendable {
        public protocol Interface {
            func create(
                certificateName: String,
                _ request: MicrosoftAzureKeyVaultContracts.API.Certificates.Pending.Merge.Request.Create
            ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.CertificateBundle
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Pending.Merge: HTTP.Interface {}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Pending.Merge.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "certificates"
        \.certificateName
        "pending/merge"
        HTTP.Query.Pair("api-version", "2026-04-01")
        HTTP.Body.json(MicrosoftAzureKeyVaultContracts.API.Certificates.Pending.Merge.Request.Create.self)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Pending.Merge {
    public enum Request {}
}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Pending.Merge.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var x5c: [IETF.RFC.`4648`.Base64.Bytes]
        public var attributes: Microsoft.Azure.`Key Vault`.CertificateAttributes?
        public var tags: [String: String]?

        public init(x5c: [IETF.RFC.`4648`.Base64.Bytes], attributes: Microsoft.Azure.`Key Vault`.CertificateAttributes? = nil, tags: [String: String]? = nil) {
            self.x5c = x5c
            self.attributes = attributes
            self.tags = tags
        }
    }
}
