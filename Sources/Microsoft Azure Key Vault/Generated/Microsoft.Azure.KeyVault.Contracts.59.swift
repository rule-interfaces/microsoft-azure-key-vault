public import IETF_RFC_3986
public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.KeyVault.Path.Pages {
    public struct DeletedSecrets: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
    }
}

extension Microsoft.Azure.KeyVault.Path.Pages {
    public var deletedSecrets: Microsoft.Azure.KeyVault.Path.Pages.DeletedSecrets { .init(contract: contract) }
}

extension Microsoft.Azure.KeyVault.Path.Pages.DeletedSecrets {
    public func list(url: IETF.RFC.`3986`.URI) async throws(Microsoft.Azure.KeyVault.Failure) -> Microsoft.Azure.KeyVault.DeletedSecretListResult {
        try await self.contract.pages.deletedSecrets.list(url: url)
    }
}
