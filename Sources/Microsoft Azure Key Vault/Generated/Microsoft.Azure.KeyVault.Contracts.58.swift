public import IETF_RFC_3986
public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.KeyVault.Path.Pages {
    public struct Secrets: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
    }
}

extension Microsoft.Azure.KeyVault.Path.Pages {
    public var secrets: Microsoft.Azure.KeyVault.Path.Pages.Secrets { .init(contract: contract) }
}

extension Microsoft.Azure.KeyVault.Path.Pages.Secrets {
    public func list(url: IETF.RFC.`3986`.URI) async throws(Microsoft.Azure.KeyVault.Failure) -> Microsoft.Azure.KeyVault.SecretListResult { try await self.contract.pages.secrets.list(url: url) }
}
