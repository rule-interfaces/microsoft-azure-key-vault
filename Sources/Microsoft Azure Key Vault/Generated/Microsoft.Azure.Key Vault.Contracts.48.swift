public import IETF_RFC_4648
public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.`Key Vault`.Path.Certificates {
    public struct Restore: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
    }
}

extension Microsoft.Azure.`Key Vault`.Path.Certificates {
    public var restore: Microsoft.Azure.`Key Vault`.Path.Certificates.Restore { .init(contract: contract) }
}

extension Microsoft.Azure.`Key Vault`.Path.Certificates.Restore {
    public func create(value: IETF.RFC.`4648`.Base64.URL.Unpadded) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.CertificateBundle {
        try await self.contract.certificates.restore.create(MicrosoftAzureKeyVaultContracts.API.Certificates.Restore.Request.Create(value: value))
    }
}
