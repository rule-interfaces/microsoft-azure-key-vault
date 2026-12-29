public import IETF_RFC_4648
public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.KeyVault.Path.Certificates {
    public struct Restore: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
    }
}

extension Microsoft.Azure.KeyVault.Path.Certificates {
    public var restore: Microsoft.Azure.KeyVault.Path.Certificates.Restore { .init(contract: contract) }
}

extension Microsoft.Azure.KeyVault.Path.Certificates.Restore {
    public func create(value: IETF.RFC.`4648`.Base64.URL.Unpadded) async throws(Microsoft.Azure.KeyVault.Failure) -> Microsoft.Azure.KeyVault.CertificateBundle {
        try await self.contract.certificates.restore.create(MicrosoftAzureKeyVaultContracts.API.Certificates.Restore.Request.Create(value: value))
    }
}
