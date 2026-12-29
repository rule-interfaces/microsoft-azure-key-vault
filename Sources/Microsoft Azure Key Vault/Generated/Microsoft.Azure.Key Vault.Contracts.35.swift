public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.`Key Vault`.Path.Secrets {
    public struct Item: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
        package let secretName: String
    }
}

extension Microsoft.Azure.`Key Vault`.Path.Secrets {
    public func callAsFunction(_ secretName: String) -> Microsoft.Azure.`Key Vault`.Path.Secrets.Item { .init(contract: contract, secretName: secretName) }
}

extension Microsoft.Azure.`Key Vault`.Path.Secrets.Item {
    public func get(outContentType: String? = nil) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.SecretBundle {
        try await self.contract.secrets.get(secretName: self.secretName, MicrosoftAzureKeyVaultContracts.API.Secrets.Request.GetSecretNameQuery(outContentType: outContentType))
    }

    public func set(
        value: String,
        tags: [String: String]? = nil,
        contentType: String? = nil,
        attributes: Microsoft.Azure.`Key Vault`.SecretAttributes? = nil
    ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.SecretBundle {
        try await self.contract.secrets.set(
            secretName: self.secretName,
            MicrosoftAzureKeyVaultContracts.API.Secrets.Request.Set(value: value, tags: tags, contentType: contentType, attributes: attributes)
        )
    }

    public func delete() async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.DeletedSecretBundle { try await self.contract.secrets.delete(secretName: self.secretName) }

    public func backup() async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.BackupSecretResult { try await self.contract.secrets.backup(secretName: self.secretName) }
}
