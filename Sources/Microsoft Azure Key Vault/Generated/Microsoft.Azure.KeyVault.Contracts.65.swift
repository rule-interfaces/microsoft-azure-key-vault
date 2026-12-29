public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.KeyVault.Path {
    public struct Secret: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
        package let secretName: String
        package let secretVersion: String
    }
}

extension Microsoft.Azure.KeyVault.Path {
    public func secret(_ secretName: String, _ secretVersion: String) -> Microsoft.Azure.KeyVault.Path.Secret { .init(contract: contract, secretName: secretName, secretVersion: secretVersion) }
}

extension Microsoft.Azure.KeyVault.Path.Secret {
    public func get(
        outContentType: MicrosoftAzureKeyVaultContracts.API.Secrets.Request.GetSecretNameSecretVersionQuery.OutContentType? = nil
    ) async throws(Microsoft.Azure.KeyVault.Failure) -> Microsoft.Azure.KeyVault.SecretBundle {
        try await self.contract.secrets.get(
            secretName: self.secretName,
            secretVersion: self.secretVersion,
            MicrosoftAzureKeyVaultContracts.API.Secrets.Request.GetSecretNameSecretVersionQuery(outContentType: outContentType)
        )
    }

    public func update(
        contentType: String? = nil,
        attributes: Microsoft.Azure.KeyVault.SecretAttributes? = nil,
        tags: [String: String]? = nil
    ) async throws(Microsoft.Azure.KeyVault.Failure) -> Microsoft.Azure.KeyVault.SecretBundle {
        try await self.contract.secrets.update(
            secretName: self.secretName,
            secretVersion: self.secretVersion,
            MicrosoftAzureKeyVaultContracts.API.Secrets.Request.Update(contentType: contentType, attributes: attributes, tags: tags)
        )
    }
}
