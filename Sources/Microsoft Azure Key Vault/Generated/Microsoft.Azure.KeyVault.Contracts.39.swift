public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.KeyVault.Path {
    public struct Keys: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
    }
}

extension Microsoft.Azure.KeyVault.Path {
    public var keys: Microsoft.Azure.KeyVault.Path.Keys { .init(contract: contract) }
}

extension Microsoft.Azure.KeyVault.Path.Keys {
    public func list(maxresults: Int32? = nil) async throws(Microsoft.Azure.KeyVault.Failure) -> Microsoft.Azure.KeyVault.KeyListResult {
        try await self.contract.keys.list(MicrosoftAzureKeyVaultContracts.API.Keys.Request.ListQuery(maxresults: maxresults))
    }
}
