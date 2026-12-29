public import IETF_RFC_4648
public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.KeyVault.Path.Secrets {
    public struct Restore: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
    }
}

extension Microsoft.Azure.KeyVault.Path.Secrets {
    public var restore: Microsoft.Azure.KeyVault.Path.Secrets.Restore { .init(contract: contract) }
}

extension Microsoft.Azure.KeyVault.Path.Secrets.Restore {
    public func create(value: IETF.RFC.`4648`.Base64.URL.Unpadded) async throws(Microsoft.Azure.KeyVault.Failure) -> Microsoft.Azure.KeyVault.SecretBundle {
        try await self.contract.secrets.restore.create(MicrosoftAzureKeyVaultContracts.API.Secrets.Restore.Request.Create(value: value))
    }
}
