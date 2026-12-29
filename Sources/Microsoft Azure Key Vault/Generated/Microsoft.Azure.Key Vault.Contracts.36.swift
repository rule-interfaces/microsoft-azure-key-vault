public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.`Key Vault`.Path.Secrets.Item {
    public struct Versions: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
        package let secretName: String
    }
}

extension Microsoft.Azure.`Key Vault`.Path.Secrets.Item {
    public var versions: Microsoft.Azure.`Key Vault`.Path.Secrets.Item.Versions { .init(contract: contract, secretName: secretName) }
}

extension Microsoft.Azure.`Key Vault`.Path.Secrets.Item.Versions {
    public func list(maxresults: Int32? = nil) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.SecretListResult {
        try await self.contract.secrets.versions.list(secretName: self.secretName, MicrosoftAzureKeyVaultContracts.API.Secrets.Versions.Request.ListQuery(maxresults: maxresults))
    }
}
