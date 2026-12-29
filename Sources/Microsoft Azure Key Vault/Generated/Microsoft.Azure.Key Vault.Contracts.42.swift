public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.`Key Vault`.Path.Keys.Item {
    public struct RotationPolicy: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
        package let keyName: String
    }
}

extension Microsoft.Azure.`Key Vault`.Path.Keys.Item {
    public var rotationPolicy: Microsoft.Azure.`Key Vault`.Path.Keys.Item.RotationPolicy { .init(contract: contract, keyName: keyName) }
}

extension Microsoft.Azure.`Key Vault`.Path.Keys.Item.RotationPolicy {
    public func get() async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.KeyRotationPolicy { try await self.contract.keys.rotationPolicy.get(keyName: self.keyName) }

    public func set(
        id: String? = nil,
        lifetimeActions: [Microsoft.Azure.`Key Vault`.LifetimeActions]? = nil,
        attributes: Microsoft.Azure.`Key Vault`.KeyRotationPolicyAttributes? = nil
    ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.KeyRotationPolicy {
        try await self.contract.keys.rotationPolicy.set(
            keyName: self.keyName,
            MicrosoftAzureKeyVaultContracts.API.Keys.RotationPolicy.Request.Set(id: id, lifetimeActions: lifetimeActions, attributes: attributes)
        )
    }
}
