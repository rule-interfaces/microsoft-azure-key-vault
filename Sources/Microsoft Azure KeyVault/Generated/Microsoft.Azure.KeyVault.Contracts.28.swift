public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MicrosoftAzureKeyVaultContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pages: Pages.Interface, Sendable {
        public protocol Interface {
            var secrets: MicrosoftAzureKeyVaultContracts.API.Pages.Secrets { get }
            var deletedSecrets: MicrosoftAzureKeyVaultContracts.API.Pages.DeletedSecrets { get }
            var keys: MicrosoftAzureKeyVaultContracts.API.Pages.Keys { get }
            var deletedKeys: MicrosoftAzureKeyVaultContracts.API.Pages.DeletedKeys { get }
            var certificates: MicrosoftAzureKeyVaultContracts.API.Pages.Certificates { get }
            var issuers: MicrosoftAzureKeyVaultContracts.API.Pages.Issuers { get }
            var deletedCertificates: MicrosoftAzureKeyVaultContracts.API.Pages.DeletedCertificates { get }
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Pages: HTTP.Interface {}
