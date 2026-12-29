public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.KeyVault.Path.Keys.Item {
    public struct RotationPolicy: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
        package let keyName: String
    }
}

extension Microsoft.Azure.KeyVault.Path.Keys.Item {
    public var rotationPolicy: Microsoft.Azure.KeyVault.Path.Keys.Item.RotationPolicy { .init(contract: contract, keyName: keyName) }
}

extension Microsoft.Azure.KeyVault.Path.Keys.Item.RotationPolicy {
    public func get() async throws(Microsoft.Azure.KeyVault.Failure) -> Microsoft.Azure.KeyVault.KeyRotationPolicy { try await self.contract.keys.rotationPolicy.get(keyName: self.keyName) }

    public func set(
        id: String? = nil,
        lifetimeActions: [Microsoft.Azure.KeyVault.LifetimeActions]? = nil,
        attributes: Microsoft.Azure.KeyVault.KeyRotationPolicyAttributes? = nil
    ) async throws(Microsoft.Azure.KeyVault.Failure) -> Microsoft.Azure.KeyVault.KeyRotationPolicy {
        try await self.contract.keys.rotationPolicy.set(
            keyName: self.keyName,
            MicrosoftAzureKeyVaultContracts.API.Keys.RotationPolicy.Request.Set(id: id, lifetimeActions: lifetimeActions, attributes: attributes)
        )
    }
}
