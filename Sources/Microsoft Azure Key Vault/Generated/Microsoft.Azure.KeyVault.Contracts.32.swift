public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.KeyVault.Path.DeletedSecrets {
    public struct Item: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
        package let secretName: String
    }
}

extension Microsoft.Azure.KeyVault.Path.DeletedSecrets {
    public func callAsFunction(_ secretName: String) -> Microsoft.Azure.KeyVault.Path.DeletedSecrets.Item { .init(contract: contract, secretName: secretName) }
}

extension Microsoft.Azure.KeyVault.Path.DeletedSecrets.Item {
    public func get() async throws(Microsoft.Azure.KeyVault.Failure) -> Microsoft.Azure.KeyVault.DeletedSecretBundle { try await self.contract.deletedSecrets.get(secretName: self.secretName) }

    public func delete() async throws(Microsoft.Azure.KeyVault.Failure) { try await self.contract.deletedSecrets.delete(secretName: self.secretName) }

    public func recover() async throws(Microsoft.Azure.KeyVault.Failure) -> Microsoft.Azure.KeyVault.SecretBundle { try await self.contract.deletedSecrets.recover(secretName: self.secretName) }
}
