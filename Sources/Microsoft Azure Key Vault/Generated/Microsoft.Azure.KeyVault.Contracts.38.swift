public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.KeyVault.Path.DeletedKeys {
    public struct Item: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
        package let keyName: String
    }
}

extension Microsoft.Azure.KeyVault.Path.DeletedKeys {
    public func callAsFunction(_ keyName: String) -> Microsoft.Azure.KeyVault.Path.DeletedKeys.Item { .init(contract: contract, keyName: keyName) }
}

extension Microsoft.Azure.KeyVault.Path.DeletedKeys.Item {
    public func get() async throws(Microsoft.Azure.KeyVault.Failure) -> Microsoft.Azure.KeyVault.DeletedKeyBundle { try await self.contract.deletedKeys.get(keyName: self.keyName) }

    public func delete() async throws(Microsoft.Azure.KeyVault.Failure) { try await self.contract.deletedKeys.delete(keyName: self.keyName) }

    public func recover() async throws(Microsoft.Azure.KeyVault.Failure) -> Microsoft.Azure.KeyVault.KeyBundle { try await self.contract.deletedKeys.recover(keyName: self.keyName) }
}
