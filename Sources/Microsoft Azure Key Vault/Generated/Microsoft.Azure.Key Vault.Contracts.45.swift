public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.`Key Vault`.Path {
    public struct Certificates: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
    }
}

extension Microsoft.Azure.`Key Vault`.Path {
    public var certificates: Microsoft.Azure.`Key Vault`.Path.Certificates { .init(contract: contract) }
}

extension Microsoft.Azure.`Key Vault`.Path.Certificates {
    public func list(maxresults: Int32? = nil, includePending: Bool? = nil) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.CertificateListResult {
        try await self.contract.certificates.list(MicrosoftAzureKeyVaultContracts.API.Certificates.Request.ListQuery(maxresults: maxresults, includePending: includePending))
    }
}
