public import IETF_RFC_3986
public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.`Key Vault`.Path.Pages {
    public struct DeletedCertificates: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
    }
}

extension Microsoft.Azure.`Key Vault`.Path.Pages {
    public var deletedCertificates: Microsoft.Azure.`Key Vault`.Path.Pages.DeletedCertificates { .init(contract: contract) }
}

extension Microsoft.Azure.`Key Vault`.Path.Pages.DeletedCertificates {
    public func list(url: IETF.RFC.`3986`.URI) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.DeletedCertificateListResult {
        try await self.contract.pages.deletedCertificates.list(url: url)
    }
}
