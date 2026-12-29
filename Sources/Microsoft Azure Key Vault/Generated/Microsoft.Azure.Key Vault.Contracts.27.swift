public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
import JSON
public import Microsoft_Azure_Key_Vault_Types

extension MicrosoftAzureKeyVaultContracts.API.Pages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DeletedCertificates: DeletedCertificates.Interface, Sendable {
        public protocol Interface {
            func list(url: IETF.RFC.`3986`.URI) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.DeletedCertificateListResult
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Pages.DeletedCertificates: HTTP.Interface {}

extension MicrosoftAzureKeyVaultContracts.API.Pages.DeletedCertificates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Target.Address()
    }

    public static var isAddressed: Bool { true }
}
