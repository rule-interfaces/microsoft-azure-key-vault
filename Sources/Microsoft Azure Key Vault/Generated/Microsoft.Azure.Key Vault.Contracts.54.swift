public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.`Key Vault`.Path.Certificates.Item {
    public struct Versions: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
        package let certificateName: String
    }
}

extension Microsoft.Azure.`Key Vault`.Path.Certificates.Item {
    public var versions: Microsoft.Azure.`Key Vault`.Path.Certificates.Item.Versions { .init(contract: contract, certificateName: certificateName) }
}

extension Microsoft.Azure.`Key Vault`.Path.Certificates.Item.Versions {
    public func list(maxresults: Int32? = nil) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.CertificateListResult {
        try await self.contract.certificates.versions.list(certificateName: self.certificateName, MicrosoftAzureKeyVaultContracts.API.Certificates.Versions.Request.ListQuery(maxresults: maxresults))
    }
}
