public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.`Key Vault`.Path {
    public struct DeletedKeys: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
    }
}

extension Microsoft.Azure.`Key Vault`.Path {
    public var deletedKeys: Microsoft.Azure.`Key Vault`.Path.DeletedKeys { .init(contract: contract) }
}

extension Microsoft.Azure.`Key Vault`.Path.DeletedKeys {
    public func list(maxresults: Int32? = nil) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.DeletedKeyListResult {
        try await self.contract.deletedKeys.list(MicrosoftAzureKeyVaultContracts.API.DeletedKeys.Request.ListQuery(maxresults: maxresults))
    }
}
