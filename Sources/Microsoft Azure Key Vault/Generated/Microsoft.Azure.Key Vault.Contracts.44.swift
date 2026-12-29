public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.`Key Vault`.Path {
    public struct RandomBytes: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
    }
}

extension Microsoft.Azure.`Key Vault`.Path {
    public var randomBytes: Microsoft.Azure.`Key Vault`.Path.RandomBytes { .init(contract: contract) }
}

extension Microsoft.Azure.`Key Vault`.Path.RandomBytes {
    public func create(count: Int32) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.RandomBytes {
        try await self.contract.randomBytes.create(MicrosoftAzureKeyVaultContracts.API.RandomBytes.Request.Create(count: count))
    }
}
