public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.`Key Vault`.Path.Key {
    public struct Attestation: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
        package let keyName: String
        package let keyVersion: String
    }
}

extension Microsoft.Azure.`Key Vault`.Path.Key {
    public var attestation: Microsoft.Azure.`Key Vault`.Path.Key.Attestation { .init(contract: contract, keyName: keyName, keyVersion: keyVersion) }
}

extension Microsoft.Azure.`Key Vault`.Path.Key.Attestation {
    public func get() async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.KeyBundle {
        try await self.contract.keys.attestation.get(keyName: self.keyName, keyVersion: self.keyVersion)
    }
}
