public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.KeyVault.Path {
    public struct DeletedSecrets: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
    }
}

extension Microsoft.Azure.KeyVault.Path {
    public var deletedSecrets: Microsoft.Azure.KeyVault.Path.DeletedSecrets { .init(contract: contract) }
}

extension Microsoft.Azure.KeyVault.Path.DeletedSecrets {
    public func list(maxresults: Int32? = nil) async throws(Microsoft.Azure.KeyVault.Failure) -> Microsoft.Azure.KeyVault.DeletedSecretListResult {
        try await self.contract.deletedSecrets.list(MicrosoftAzureKeyVaultContracts.API.DeletedSecrets.Request.ListQuery(maxresults: maxresults))
    }
}
