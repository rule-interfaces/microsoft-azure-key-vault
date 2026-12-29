public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.KeyVault.Path.Key {
    public struct Attestation: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
        package let keyName: String
        package let keyVersion: String
    }
}

extension Microsoft.Azure.KeyVault.Path.Key {
    public var attestation: Microsoft.Azure.KeyVault.Path.Key.Attestation { .init(contract: contract, keyName: keyName, keyVersion: keyVersion) }
}

extension Microsoft.Azure.KeyVault.Path.Key.Attestation {
    public func get() async throws(Microsoft.Azure.KeyVault.Failure) -> Microsoft.Azure.KeyVault.KeyBundle {
        try await self.contract.keys.attestation.get(keyName: self.keyName, keyVersion: self.keyVersion)
    }
}
