public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.KeyVault.Path {
    public struct DeletedKeys: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
    }
}

extension Microsoft.Azure.KeyVault.Path {
    public var deletedKeys: Microsoft.Azure.KeyVault.Path.DeletedKeys { .init(contract: contract) }
}

extension Microsoft.Azure.KeyVault.Path.DeletedKeys {
    public func list(maxresults: Int32? = nil) async throws(Microsoft.Azure.KeyVault.Failure) -> Microsoft.Azure.KeyVault.DeletedKeyListResult {
        try await self.contract.deletedKeys.list(MicrosoftAzureKeyVaultContracts.API.DeletedKeys.Request.ListQuery(maxresults: maxresults))
    }
}
