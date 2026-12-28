public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MicrosoftAzureKeyVaultContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var deletedSecrets: MicrosoftAzureKeyVaultContracts.API.DeletedSecrets { get }
            var secrets: MicrosoftAzureKeyVaultContracts.API.Secrets { get }
            var deletedKeys: MicrosoftAzureKeyVaultContracts.API.DeletedKeys { get }
            var keys: MicrosoftAzureKeyVaultContracts.API.Keys { get }
            var randomBytes: MicrosoftAzureKeyVaultContracts.API.RandomBytes { get }
            var certificates: MicrosoftAzureKeyVaultContracts.API.Certificates { get }
            var deletedCertificates: MicrosoftAzureKeyVaultContracts.API.DeletedCertificates { get }
            var pages: MicrosoftAzureKeyVaultContracts.API.Pages { get }
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API: HTTP.Interface {}
