public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.`Key Vault`.Path.DeletedKeys {
    public struct Item: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
        package let keyName: String
    }
}

extension Microsoft.Azure.`Key Vault`.Path.DeletedKeys {
    public func callAsFunction(_ keyName: String) -> Microsoft.Azure.`Key Vault`.Path.DeletedKeys.Item { .init(contract: contract, keyName: keyName) }
}

extension Microsoft.Azure.`Key Vault`.Path.DeletedKeys.Item {
    public func get() async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.DeletedKeyBundle { try await self.contract.deletedKeys.get(keyName: self.keyName) }

    public func delete() async throws(Microsoft.Azure.`Key Vault`.Failure) { try await self.contract.deletedKeys.delete(keyName: self.keyName) }

    public func recover() async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.KeyBundle { try await self.contract.deletedKeys.recover(keyName: self.keyName) }
}
