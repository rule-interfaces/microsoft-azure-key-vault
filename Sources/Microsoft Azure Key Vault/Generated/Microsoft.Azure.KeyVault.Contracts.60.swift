public import IETF_RFC_3986
public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.KeyVault.Path.Pages {
    public struct Keys: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
    }
}

extension Microsoft.Azure.KeyVault.Path.Pages {
    public var keys: Microsoft.Azure.KeyVault.Path.Pages.Keys { .init(contract: contract) }
}

extension Microsoft.Azure.KeyVault.Path.Pages.Keys {
    public func list(url: IETF.RFC.`3986`.URI) async throws(Microsoft.Azure.KeyVault.Failure) -> Microsoft.Azure.KeyVault.KeyListResult { try await self.contract.pages.keys.list(url: url) }
}
