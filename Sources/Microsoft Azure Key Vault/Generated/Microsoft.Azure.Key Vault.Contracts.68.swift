public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.`Key Vault`.Path {
    public struct Certificate: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
        package let certificateName: String
        package let certificateVersion: String
    }
}

extension Microsoft.Azure.`Key Vault`.Path {
    public func certificate(_ certificateName: String, _ certificateVersion: String) -> Microsoft.Azure.`Key Vault`.Path.Certificate {
        .init(contract: contract, certificateName: certificateName, certificateVersion: certificateVersion)
    }
}

extension Microsoft.Azure.`Key Vault`.Path.Certificate {
    public func get() async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.CertificateBundle {
        try await self.contract.certificates.get(certificateName: self.certificateName, certificateVersion: self.certificateVersion)
    }

    public func update(
        policy: Microsoft.Azure.`Key Vault`.CertificatePolicy? = nil,
        attributes: Microsoft.Azure.`Key Vault`.CertificateAttributes? = nil,
        tags: [String: String]? = nil
    ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.CertificateBundle {
        try await self.contract.certificates.update(
            certificateName: self.certificateName,
            certificateVersion: self.certificateVersion,
            MicrosoftAzureKeyVaultContracts.API.Certificates.Request.Update(policy: policy, attributes: attributes, tags: tags)
        )
    }
}
