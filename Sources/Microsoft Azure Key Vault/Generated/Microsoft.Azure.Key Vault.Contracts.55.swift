public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.`Key Vault`.Path {
    public struct DeletedCertificates: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
    }
}

extension Microsoft.Azure.`Key Vault`.Path {
    public var deletedCertificates: Microsoft.Azure.`Key Vault`.Path.DeletedCertificates { .init(contract: contract) }
}

extension Microsoft.Azure.`Key Vault`.Path.DeletedCertificates {
    public func list(maxresults: Int32? = nil, includePending: Bool? = nil) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.DeletedCertificateListResult {
        try await self.contract.deletedCertificates.list(MicrosoftAzureKeyVaultContracts.API.DeletedCertificates.Request.ListQuery(maxresults: maxresults, includePending: includePending))
    }
}
