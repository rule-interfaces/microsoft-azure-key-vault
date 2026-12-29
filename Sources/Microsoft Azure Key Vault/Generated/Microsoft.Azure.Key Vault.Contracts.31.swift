public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.`Key Vault`.Path {
    public struct DeletedSecrets: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
    }
}

extension Microsoft.Azure.`Key Vault`.Path {
    public var deletedSecrets: Microsoft.Azure.`Key Vault`.Path.DeletedSecrets { .init(contract: contract) }
}

extension Microsoft.Azure.`Key Vault`.Path.DeletedSecrets {
    public func list(maxresults: Int32? = nil) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.DeletedSecretListResult {
        try await self.contract.deletedSecrets.list(MicrosoftAzureKeyVaultContracts.API.DeletedSecrets.Request.ListQuery(maxresults: maxresults))
    }
}
