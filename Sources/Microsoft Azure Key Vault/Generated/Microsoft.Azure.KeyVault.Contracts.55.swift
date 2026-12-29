public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.KeyVault.Path {
    public struct DeletedCertificates: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
    }
}

extension Microsoft.Azure.KeyVault.Path {
    public var deletedCertificates: Microsoft.Azure.KeyVault.Path.DeletedCertificates { .init(contract: contract) }
}

extension Microsoft.Azure.KeyVault.Path.DeletedCertificates {
    public func list(maxresults: Int32? = nil, includePending: Bool? = nil) async throws(Microsoft.Azure.KeyVault.Failure) -> Microsoft.Azure.KeyVault.DeletedCertificateListResult {
        try await self.contract.deletedCertificates.list(MicrosoftAzureKeyVaultContracts.API.DeletedCertificates.Request.ListQuery(maxresults: maxresults, includePending: includePending))
    }
}
