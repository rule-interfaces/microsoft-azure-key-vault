public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.`Key Vault`.Path {
    public struct Keys: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
    }
}

extension Microsoft.Azure.`Key Vault`.Path {
    public var keys: Microsoft.Azure.`Key Vault`.Path.Keys { .init(contract: contract) }
}

extension Microsoft.Azure.`Key Vault`.Path.Keys {
    public func list(maxresults: Int32? = nil) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.KeyListResult {
        try await self.contract.keys.list(MicrosoftAzureKeyVaultContracts.API.Keys.Request.ListQuery(maxresults: maxresults))
    }
}
