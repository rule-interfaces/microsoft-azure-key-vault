public import IETF_RFC_4648
public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.`Key Vault`.Path {
    public struct Key: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
        package let keyName: String
        package let keyVersion: String
    }
}

extension Microsoft.Azure.`Key Vault`.Path {
    public func key(_ keyName: String, _ keyVersion: String) -> Microsoft.Azure.`Key Vault`.Path.Key { .init(contract: contract, keyName: keyName, keyVersion: keyVersion) }
}

extension Microsoft.Azure.`Key Vault`.Path.Key {
    public func get() async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.KeyBundle {
        try await self.contract.keys.get(keyName: self.keyName, keyVersion: self.keyVersion)
    }

    public func update(
        keyOps: [MicrosoftAzureKeyVaultContracts.API.Keys.Request.Update.KeyOps]? = nil,
        attributes: Microsoft.Azure.`Key Vault`.KeyAttributes? = nil,
        tags: [String: String]? = nil,
        releasePolicy: Microsoft.Azure.`Key Vault`.KeyReleasePolicy? = nil
    ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.KeyBundle {
        try await self.contract.keys.update(
            keyName: self.keyName,
            keyVersion: self.keyVersion,
            MicrosoftAzureKeyVaultContracts.API.Keys.Request.Update(keyOps: keyOps, attributes: attributes, tags: tags, releasePolicy: releasePolicy)
        )
    }

    public func decrypt(
        alg: MicrosoftAzureKeyVaultContracts.API.Keys.Request.Decrypt.Alg,
        value: IETF.RFC.`4648`.Base64.URL.Unpadded,
        iv: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil,
        aad: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil,
        tag: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil
    ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.KeyOperationResult {
        try await self.contract.keys.decrypt(
            keyName: self.keyName,
            keyVersion: self.keyVersion,
            MicrosoftAzureKeyVaultContracts.API.Keys.Request.Decrypt(alg: alg, value: value, iv: iv, aad: aad, tag: tag)
        )
    }

    public func encrypt(
        alg: MicrosoftAzureKeyVaultContracts.API.Keys.Request.Encrypt.Alg,
        value: IETF.RFC.`4648`.Base64.URL.Unpadded,
        iv: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil,
        aad: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil,
        tag: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil
    ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.KeyOperationResult {
        try await self.contract.keys.encrypt(
            keyName: self.keyName,
            keyVersion: self.keyVersion,
            MicrosoftAzureKeyVaultContracts.API.Keys.Request.Encrypt(alg: alg, value: value, iv: iv, aad: aad, tag: tag)
        )
    }

    public func release(
        target: String,
        nonce: String? = nil,
        enc: MicrosoftAzureKeyVaultContracts.API.Keys.Request.Release.Enc? = nil
    ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.KeyReleaseResult {
        try await self.contract.keys.release(keyName: self.keyName, keyVersion: self.keyVersion, MicrosoftAzureKeyVaultContracts.API.Keys.Request.Release(target: target, nonce: nonce, enc: enc))
    }

    public func secureUnwrapKey(
        alg: MicrosoftAzureKeyVaultContracts.API.Keys.Request.SecureUnwrapKey.Alg,
        value: IETF.RFC.`4648`.Base64.URL.Unpadded,
        target: String
    ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.SecureKeyOperationResult {
        try await self.contract.keys.secureUnwrapKey(
            keyName: self.keyName,
            keyVersion: self.keyVersion,
            MicrosoftAzureKeyVaultContracts.API.Keys.Request.SecureUnwrapKey(alg: alg, value: value, target: target)
        )
    }

    public func secureWrapKey(
        alg: MicrosoftAzureKeyVaultContracts.API.Keys.Request.SecureWrapKey.Alg
    ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.SecureKeyOperationResult {
        try await self.contract.keys.secureWrapKey(keyName: self.keyName, keyVersion: self.keyVersion, MicrosoftAzureKeyVaultContracts.API.Keys.Request.SecureWrapKey(alg: alg))
    }

    public func sign(
        alg: MicrosoftAzureKeyVaultContracts.API.Keys.Request.Sign.Alg,
        value: IETF.RFC.`4648`.Base64.URL.Unpadded
    ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.KeyOperationResult {
        try await self.contract.keys.sign(keyName: self.keyName, keyVersion: self.keyVersion, MicrosoftAzureKeyVaultContracts.API.Keys.Request.Sign(alg: alg, value: value))
    }

    public func unwrapKey(
        alg: MicrosoftAzureKeyVaultContracts.API.Keys.Request.UnwrapKey.Alg,
        value: IETF.RFC.`4648`.Base64.URL.Unpadded,
        iv: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil,
        aad: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil,
        tag: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil
    ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.KeyOperationResult {
        try await self.contract.keys.unwrapKey(
            keyName: self.keyName,
            keyVersion: self.keyVersion,
            MicrosoftAzureKeyVaultContracts.API.Keys.Request.UnwrapKey(alg: alg, value: value, iv: iv, aad: aad, tag: tag)
        )
    }

    public func verify(
        alg: MicrosoftAzureKeyVaultContracts.API.Keys.Request.Verify.Alg,
        digest: IETF.RFC.`4648`.Base64.URL.Unpadded,
        value: IETF.RFC.`4648`.Base64.URL.Unpadded
    ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.KeyVerifyResult {
        try await self.contract.keys.verify(keyName: self.keyName, keyVersion: self.keyVersion, MicrosoftAzureKeyVaultContracts.API.Keys.Request.Verify(alg: alg, digest: digest, value: value))
    }

    public func wrapKey(
        alg: MicrosoftAzureKeyVaultContracts.API.Keys.Request.WrapKey.Alg,
        value: IETF.RFC.`4648`.Base64.URL.Unpadded,
        iv: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil,
        aad: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil,
        tag: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil
    ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.KeyOperationResult {
        try await self.contract.keys.wrapKey(
            keyName: self.keyName,
            keyVersion: self.keyVersion,
            MicrosoftAzureKeyVaultContracts.API.Keys.Request.WrapKey(alg: alg, value: value, iv: iv, aad: aad, tag: tag)
        )
    }
}
