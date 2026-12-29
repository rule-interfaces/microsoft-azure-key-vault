public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.KeyVault.Path {
    public struct Certificate: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
        package let certificateName: String
        package let certificateVersion: String
    }
}

extension Microsoft.Azure.KeyVault.Path {
    public func certificate(_ certificateName: String, _ certificateVersion: String) -> Microsoft.Azure.KeyVault.Path.Certificate {
        .init(contract: contract, certificateName: certificateName, certificateVersion: certificateVersion)
    }
}

extension Microsoft.Azure.KeyVault.Path.Certificate {
    public func get() async throws(Microsoft.Azure.KeyVault.Failure) -> Microsoft.Azure.KeyVault.CertificateBundle {
        try await self.contract.certificates.get(certificateName: self.certificateName, certificateVersion: self.certificateVersion)
    }

    public func update(
        policy: Microsoft.Azure.KeyVault.CertificatePolicy? = nil,
        attributes: Microsoft.Azure.KeyVault.CertificateAttributes? = nil,
        tags: [String: String]? = nil
    ) async throws(Microsoft.Azure.KeyVault.Failure) -> Microsoft.Azure.KeyVault.CertificateBundle {
        try await self.contract.certificates.update(
            certificateName: self.certificateName,
            certificateVersion: self.certificateVersion,
            MicrosoftAzureKeyVaultContracts.API.Certificates.Request.Update(policy: policy, attributes: attributes, tags: tags)
        )
    }
}
