public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.KeyVault.Path {
    public struct Secrets: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
    }
}

extension Microsoft.Azure.KeyVault.Path {
    public var secrets: Microsoft.Azure.KeyVault.Path.Secrets { .init(contract: contract) }
}

extension Microsoft.Azure.KeyVault.Path.Secrets {
    public func list(maxresults: Int32? = nil) async throws(Microsoft.Azure.KeyVault.Failure) -> Microsoft.Azure.KeyVault.SecretListResult {
        try await self.contract.secrets.list(MicrosoftAzureKeyVaultContracts.API.Secrets.Request.ListQuery(maxresults: maxresults))
    }
}
