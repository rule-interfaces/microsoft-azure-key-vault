public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.`Key Vault`.Path.DeletedCertificates {
    public struct Item: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
        package let certificateName: String
    }
}

extension Microsoft.Azure.`Key Vault`.Path.DeletedCertificates {
    public func callAsFunction(_ certificateName: String) -> Microsoft.Azure.`Key Vault`.Path.DeletedCertificates.Item { .init(contract: contract, certificateName: certificateName) }
}

extension Microsoft.Azure.`Key Vault`.Path.DeletedCertificates.Item {
    public func get() async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.DeletedCertificateBundle {
        try await self.contract.deletedCertificates.get(certificateName: self.certificateName)
    }

    public func delete() async throws(Microsoft.Azure.`Key Vault`.Failure) { try await self.contract.deletedCertificates.delete(certificateName: self.certificateName) }

    public func recover() async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.CertificateBundle {
        try await self.contract.deletedCertificates.recover(certificateName: self.certificateName)
    }
}
