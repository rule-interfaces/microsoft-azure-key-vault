public import IETF_RFC_3986
public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.KeyVault.Path.Pages {
    public struct DeletedKeys: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
    }
}

extension Microsoft.Azure.KeyVault.Path.Pages {
    public var deletedKeys: Microsoft.Azure.KeyVault.Path.Pages.DeletedKeys { .init(contract: contract) }
}

extension Microsoft.Azure.KeyVault.Path.Pages.DeletedKeys {
    public func list(url: IETF.RFC.`3986`.URI) async throws(Microsoft.Azure.KeyVault.Failure) -> Microsoft.Azure.KeyVault.DeletedKeyListResult {
        try await self.contract.pages.deletedKeys.list(url: url)
    }
}
