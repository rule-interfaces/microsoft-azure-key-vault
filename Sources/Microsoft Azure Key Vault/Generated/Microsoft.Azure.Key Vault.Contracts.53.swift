public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.`Key Vault`.Path.Certificates.Item {
    public struct Policy: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
        package let certificateName: String
    }
}

extension Microsoft.Azure.`Key Vault`.Path.Certificates.Item {
    public var policy: Microsoft.Azure.`Key Vault`.Path.Certificates.Item.Policy { .init(contract: contract, certificateName: certificateName) }
}

extension Microsoft.Azure.`Key Vault`.Path.Certificates.Item.Policy {
    public func get() async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.CertificatePolicy {
        try await self.contract.certificates.policy.get(certificateName: self.certificateName)
    }

    public func update(
        id: String? = nil,
        keyProps: Microsoft.Azure.`Key Vault`.KeyProperties? = nil,
        secretProps: Microsoft.Azure.`Key Vault`.SecretProperties? = nil,
        x509Props: Microsoft.Azure.`Key Vault`.X509CertificateProperties? = nil,
        lifetimeActions: [Microsoft.Azure.`Key Vault`.LifetimeAction]? = nil,
        issuer: Microsoft.Azure.`Key Vault`.IssuerParameters? = nil,
        attributes: Microsoft.Azure.`Key Vault`.CertificateAttributes? = nil,
        platformManaged: Microsoft.Azure.`Key Vault`.PlatformManaged? = nil
    ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.CertificatePolicy {
        try await self.contract.certificates.policy.update(
            certificateName: self.certificateName,
            MicrosoftAzureKeyVaultContracts.API.Certificates.Policy.Request.Update(
                id: id,
                keyProps: keyProps,
                secretProps: secretProps,
                x509Props: x509Props,
                lifetimeActions: lifetimeActions,
                issuer: issuer,
                attributes: attributes,
                platformManaged: platformManaged
            )
        )
    }
}
