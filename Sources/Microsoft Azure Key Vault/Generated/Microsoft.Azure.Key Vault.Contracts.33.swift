public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.`Key Vault`.Path {
    public struct Secrets: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
    }
}

extension Microsoft.Azure.`Key Vault`.Path {
    public var secrets: Microsoft.Azure.`Key Vault`.Path.Secrets { .init(contract: contract) }
}

extension Microsoft.Azure.`Key Vault`.Path.Secrets {
    public func list(maxresults: Int32? = nil) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.SecretListResult {
        try await self.contract.secrets.list(MicrosoftAzureKeyVaultContracts.API.Secrets.Request.ListQuery(maxresults: maxresults))
    }
}
