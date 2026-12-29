public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.`Key Vault`.Path.Certificates {
    public struct Issuer: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
        package let issuerName: String
    }
}

extension Microsoft.Azure.`Key Vault`.Path.Certificates {
    public func issuer(_ issuerName: String) -> Microsoft.Azure.`Key Vault`.Path.Certificates.Issuer { .init(contract: contract, issuerName: issuerName) }
}

extension Microsoft.Azure.`Key Vault`.Path.Certificates.Issuer {
    public func get() async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.IssuerBundle { try await self.contract.certificates.issuers.get(issuerName: self.issuerName) }

    public func set(
        provider: String,
        credentials: Microsoft.Azure.`Key Vault`.IssuerCredentials? = nil,
        orgDetails: Microsoft.Azure.`Key Vault`.OrganizationDetails? = nil,
        attributes: Microsoft.Azure.`Key Vault`.IssuerAttributes? = nil
    ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.IssuerBundle {
        try await self.contract.certificates.issuers.set(
            issuerName: self.issuerName,
            MicrosoftAzureKeyVaultContracts.API.Certificates.Issuers.Request.Set(provider: provider, credentials: credentials, orgDetails: orgDetails, attributes: attributes)
        )
    }

    public func update(
        provider: String? = nil,
        credentials: Microsoft.Azure.`Key Vault`.IssuerCredentials? = nil,
        orgDetails: Microsoft.Azure.`Key Vault`.OrganizationDetails? = nil,
        attributes: Microsoft.Azure.`Key Vault`.IssuerAttributes? = nil
    ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.IssuerBundle {
        try await self.contract.certificates.issuers.update(
            issuerName: self.issuerName,
            MicrosoftAzureKeyVaultContracts.API.Certificates.Issuers.Request.Update(provider: provider, credentials: credentials, orgDetails: orgDetails, attributes: attributes)
        )
    }

    public func delete() async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.IssuerBundle {
        try await self.contract.certificates.issuers.delete(issuerName: self.issuerName)
    }
}
