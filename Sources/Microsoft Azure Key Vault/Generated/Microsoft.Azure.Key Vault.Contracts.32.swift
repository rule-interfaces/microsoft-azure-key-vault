public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.`Key Vault`.Path.DeletedSecrets {
    public struct Item: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
        package let secretName: String
    }
}

extension Microsoft.Azure.`Key Vault`.Path.DeletedSecrets {
    public func callAsFunction(_ secretName: String) -> Microsoft.Azure.`Key Vault`.Path.DeletedSecrets.Item { .init(contract: contract, secretName: secretName) }
}

extension Microsoft.Azure.`Key Vault`.Path.DeletedSecrets.Item {
    public func get() async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.DeletedSecretBundle { try await self.contract.deletedSecrets.get(secretName: self.secretName) }

    public func delete() async throws(Microsoft.Azure.`Key Vault`.Failure) { try await self.contract.deletedSecrets.delete(secretName: self.secretName) }

    public func recover() async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.SecretBundle { try await self.contract.deletedSecrets.recover(secretName: self.secretName) }
}
