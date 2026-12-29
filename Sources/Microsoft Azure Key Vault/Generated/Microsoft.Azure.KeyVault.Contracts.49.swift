public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.KeyVault.Path.Certificates {
    public struct Issuer: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
        package let issuerName: String
    }
}

extension Microsoft.Azure.KeyVault.Path.Certificates {
    public func issuer(_ issuerName: String) -> Microsoft.Azure.KeyVault.Path.Certificates.Issuer { .init(contract: contract, issuerName: issuerName) }
}

extension Microsoft.Azure.KeyVault.Path.Certificates.Issuer {
    public func get() async throws(Microsoft.Azure.KeyVault.Failure) -> Microsoft.Azure.KeyVault.IssuerBundle { try await self.contract.certificates.issuers.get(issuerName: self.issuerName) }

    public func set(
        provider: String,
        credentials: Microsoft.Azure.KeyVault.IssuerCredentials? = nil,
        orgDetails: Microsoft.Azure.KeyVault.OrganizationDetails? = nil,
        attributes: Microsoft.Azure.KeyVault.IssuerAttributes? = nil
    ) async throws(Microsoft.Azure.KeyVault.Failure) -> Microsoft.Azure.KeyVault.IssuerBundle {
        try await self.contract.certificates.issuers.set(
            issuerName: self.issuerName,
            MicrosoftAzureKeyVaultContracts.API.Certificates.Issuers.Request.Set(provider: provider, credentials: credentials, orgDetails: orgDetails, attributes: attributes)
        )
    }

    public func update(
        provider: String? = nil,
        credentials: Microsoft.Azure.KeyVault.IssuerCredentials? = nil,
        orgDetails: Microsoft.Azure.KeyVault.OrganizationDetails? = nil,
        attributes: Microsoft.Azure.KeyVault.IssuerAttributes? = nil
    ) async throws(Microsoft.Azure.KeyVault.Failure) -> Microsoft.Azure.KeyVault.IssuerBundle {
        try await self.contract.certificates.issuers.update(
            issuerName: self.issuerName,
            MicrosoftAzureKeyVaultContracts.API.Certificates.Issuers.Request.Update(provider: provider, credentials: credentials, orgDetails: orgDetails, attributes: attributes)
        )
    }

    public func delete() async throws(Microsoft.Azure.KeyVault.Failure) -> Microsoft.Azure.KeyVault.IssuerBundle { try await self.contract.certificates.issuers.delete(issuerName: self.issuerName) }
}
