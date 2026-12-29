public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.KeyVault.Path.Certificates.Item {
    public struct Pending: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
        package let certificateName: String
    }
}

extension Microsoft.Azure.KeyVault.Path.Certificates.Item {
    public var pending: Microsoft.Azure.KeyVault.Path.Certificates.Item.Pending { .init(contract: contract, certificateName: certificateName) }
}

extension Microsoft.Azure.KeyVault.Path.Certificates.Item.Pending {
    public func get() async throws(Microsoft.Azure.KeyVault.Failure) -> Microsoft.Azure.KeyVault.CertificateOperation {
        try await self.contract.certificates.pending.get(certificateName: self.certificateName)
    }

    public func update(cancellationRequested: Bool) async throws(Microsoft.Azure.KeyVault.Failure) -> Microsoft.Azure.KeyVault.CertificateOperation {
        try await self.contract.certificates.pending.update(
            certificateName: self.certificateName,
            MicrosoftAzureKeyVaultContracts.API.Certificates.Pending.Request.Update(cancellationRequested: cancellationRequested)
        )
    }

    public func delete() async throws(Microsoft.Azure.KeyVault.Failure) -> Microsoft.Azure.KeyVault.CertificateOperation {
        try await self.contract.certificates.pending.delete(certificateName: self.certificateName)
    }
}
