public import IETF_RFC_4648
public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.KeyVault.Path.Keys {
    public struct Restore: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
    }
}

extension Microsoft.Azure.KeyVault.Path.Keys {
    public var restore: Microsoft.Azure.KeyVault.Path.Keys.Restore { .init(contract: contract) }
}

extension Microsoft.Azure.KeyVault.Path.Keys.Restore {
    public func create(value: IETF.RFC.`4648`.Base64.URL.Unpadded) async throws(Microsoft.Azure.KeyVault.Failure) -> Microsoft.Azure.KeyVault.KeyBundle {
        try await self.contract.keys.restore.create(MicrosoftAzureKeyVaultContracts.API.Keys.Restore.Request.Create(value: value))
    }
}
