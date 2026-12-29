public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.`Key Vault`.Path.Keys {
    public struct Item: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
        package let keyName: String
    }
}

extension Microsoft.Azure.`Key Vault`.Path.Keys {
    public func callAsFunction(_ keyName: String) -> Microsoft.Azure.`Key Vault`.Path.Keys.Item { .init(contract: contract, keyName: keyName) }
}

extension Microsoft.Azure.`Key Vault`.Path.Keys.Item {
    public func get() async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.KeyBundle { try await self.contract.keys.get(keyName: self.keyName) }

    public func `import`(
        key: Microsoft.Azure.`Key Vault`.JsonWebKey,
        hsm: Bool? = nil,
        attributes: Microsoft.Azure.`Key Vault`.KeyAttributes? = nil,
        tags: [String: String]? = nil,
        releasePolicy: Microsoft.Azure.`Key Vault`.KeyReleasePolicy? = nil
    ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.KeyBundle {
        try await self.contract.keys.`import`(
            keyName: self.keyName,
            MicrosoftAzureKeyVaultContracts.API.Keys.Request.Import(key: key, hsm: hsm, attributes: attributes, tags: tags, releasePolicy: releasePolicy)
        )
    }

    public func delete() async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.DeletedKeyBundle { try await self.contract.keys.delete(keyName: self.keyName) }

    public func backup() async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.BackupKeyResult { try await self.contract.keys.backup(keyName: self.keyName) }

    public func create(
        kty: MicrosoftAzureKeyVaultContracts.API.Keys.Request.Create.Kty,
        keySize: Int32? = nil,
        publicExponent: Int32? = nil,
        keyOps: [MicrosoftAzureKeyVaultContracts.API.Keys.Request.Create.KeyOps]? = nil,
        attributes: Microsoft.Azure.`Key Vault`.KeyAttributes? = nil,
        tags: [String: String]? = nil,
        crv: MicrosoftAzureKeyVaultContracts.API.Keys.Request.Create.Crv? = nil,
        releasePolicy: Microsoft.Azure.`Key Vault`.KeyReleasePolicy? = nil
    ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.KeyBundle {
        try await self.contract.keys.create(
            keyName: self.keyName,
            MicrosoftAzureKeyVaultContracts.API.Keys.Request.Create(
                kty: kty,
                keySize: keySize,
                publicExponent: publicExponent,
                keyOps: keyOps,
                attributes: attributes,
                tags: tags,
                crv: crv,
                releasePolicy: releasePolicy
            )
        )
    }

    public func rotate() async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.KeyBundle { try await self.contract.keys.rotate(keyName: self.keyName) }
}
