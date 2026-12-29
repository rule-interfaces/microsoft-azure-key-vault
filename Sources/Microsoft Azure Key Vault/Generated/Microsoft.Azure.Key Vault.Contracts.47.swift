public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.`Key Vault`.Path.Certificates {
    public struct Issuers: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
    }
}

extension Microsoft.Azure.`Key Vault`.Path.Certificates {
    public var issuers: Microsoft.Azure.`Key Vault`.Path.Certificates.Issuers { .init(contract: contract) }
}

extension Microsoft.Azure.`Key Vault`.Path.Certificates.Issuers {
    public func list(maxresults: Int32? = nil) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.CertificateIssuerListResult {
        try await self.contract.certificates.issuers.list(MicrosoftAzureKeyVaultContracts.API.Certificates.Issuers.Request.ListQuery(maxresults: maxresults))
    }
}
