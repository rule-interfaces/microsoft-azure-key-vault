public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.KeyVault.Path {
    public struct RandomBytes: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
    }
}

extension Microsoft.Azure.KeyVault.Path {
    public var randomBytes: Microsoft.Azure.KeyVault.Path.RandomBytes { .init(contract: contract) }
}

extension Microsoft.Azure.KeyVault.Path.RandomBytes {
    public func create(count: Int32) async throws(Microsoft.Azure.KeyVault.Failure) -> Microsoft.Azure.KeyVault.RandomBytes {
        try await self.contract.randomBytes.create(MicrosoftAzureKeyVaultContracts.API.RandomBytes.Request.Create(count: count))
    }
}
