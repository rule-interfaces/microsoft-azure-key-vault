public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.KeyVault.Path {
    public struct Certificates: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
    }
}

extension Microsoft.Azure.KeyVault.Path {
    public var certificates: Microsoft.Azure.KeyVault.Path.Certificates { .init(contract: contract) }
}

extension Microsoft.Azure.KeyVault.Path.Certificates {
    public func list(maxresults: Int32? = nil, includePending: Bool? = nil) async throws(Microsoft.Azure.KeyVault.Failure) -> Microsoft.Azure.KeyVault.CertificateListResult {
        try await self.contract.certificates.list(MicrosoftAzureKeyVaultContracts.API.Certificates.Request.ListQuery(maxresults: maxresults, includePending: includePending))
    }
}
