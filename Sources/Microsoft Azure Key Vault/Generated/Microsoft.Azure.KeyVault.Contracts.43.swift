public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.KeyVault.Path.Keys.Item {
    public struct Versions: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
        package let keyName: String
    }
}

extension Microsoft.Azure.KeyVault.Path.Keys.Item {
    public var versions: Microsoft.Azure.KeyVault.Path.Keys.Item.Versions { .init(contract: contract, keyName: keyName) }
}

extension Microsoft.Azure.KeyVault.Path.Keys.Item.Versions {
    public func list(maxresults: Int32? = nil) async throws(Microsoft.Azure.KeyVault.Failure) -> Microsoft.Azure.KeyVault.KeyListResult {
        try await self.contract.keys.versions.list(keyName: self.keyName, MicrosoftAzureKeyVaultContracts.API.Keys.Versions.Request.ListQuery(maxresults: maxresults))
    }
}
