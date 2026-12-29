public import IETF_RFC_3986
public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.KeyVault.Path.Pages {
    public struct DeletedCertificates: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
    }
}

extension Microsoft.Azure.KeyVault.Path.Pages {
    public var deletedCertificates: Microsoft.Azure.KeyVault.Path.Pages.DeletedCertificates { .init(contract: contract) }
}

extension Microsoft.Azure.KeyVault.Path.Pages.DeletedCertificates {
    public func list(url: IETF.RFC.`3986`.URI) async throws(Microsoft.Azure.KeyVault.Failure) -> Microsoft.Azure.KeyVault.DeletedCertificateListResult {
        try await self.contract.pages.deletedCertificates.list(url: url)
    }
}
