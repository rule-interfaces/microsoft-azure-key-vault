public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.`Key Vault`.Path.Keys.Item {
    public struct Versions: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
        package let keyName: String
    }
}

extension Microsoft.Azure.`Key Vault`.Path.Keys.Item {
    public var versions: Microsoft.Azure.`Key Vault`.Path.Keys.Item.Versions { .init(contract: contract, keyName: keyName) }
}

extension Microsoft.Azure.`Key Vault`.Path.Keys.Item.Versions {
    public func list(maxresults: Int32? = nil) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.KeyListResult {
        try await self.contract.keys.versions.list(keyName: self.keyName, MicrosoftAzureKeyVaultContracts.API.Keys.Versions.Request.ListQuery(maxresults: maxresults))
    }
}
