public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.`Key Vault`.Path.Certificates {
    public struct Item: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
        package let certificateName: String
    }
}

extension Microsoft.Azure.`Key Vault`.Path.Certificates {
    public func callAsFunction(_ certificateName: String) -> Microsoft.Azure.`Key Vault`.Path.Certificates.Item { .init(contract: contract, certificateName: certificateName) }
}

extension Microsoft.Azure.`Key Vault`.Path.Certificates.Item {
    public func get() async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.CertificateBundle {
        try await self.contract.certificates.get(certificateName: self.certificateName)
    }

    public func delete() async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.DeletedCertificateBundle {
        try await self.contract.certificates.delete(certificateName: self.certificateName)
    }

    public func backup() async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.BackupCertificateResult {
        try await self.contract.certificates.backup(certificateName: self.certificateName)
    }

    public func create(
        policy: Microsoft.Azure.`Key Vault`.CertificatePolicy? = nil,
        attributes: Microsoft.Azure.`Key Vault`.CertificateAttributes? = nil,
        tags: [String: String]? = nil,
        preserveCertOrder: Bool? = nil
    ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.CertificateOperation {
        try await self.contract.certificates.create(
            certificateName: self.certificateName,
            MicrosoftAzureKeyVaultContracts.API.Certificates.Request.Create(policy: policy, attributes: attributes, tags: tags, preserveCertOrder: preserveCertOrder)
        )
    }

    public func `import`(
        value: String,
        pwd: String? = nil,
        policy: Microsoft.Azure.`Key Vault`.CertificatePolicy? = nil,
        attributes: Microsoft.Azure.`Key Vault`.CertificateAttributes? = nil,
        tags: [String: String]? = nil,
        preserveCertOrder: Bool? = nil
    ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.CertificateBundle {
        try await self.contract.certificates.`import`(
            certificateName: self.certificateName,
            MicrosoftAzureKeyVaultContracts.API.Certificates.Request.Import(value: value, pwd: pwd, policy: policy, attributes: attributes, tags: tags, preserveCertOrder: preserveCertOrder)
        )
    }
}
