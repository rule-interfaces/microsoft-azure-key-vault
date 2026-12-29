public import IETF_RFC_3986
public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.KeyVault.Path.Pages {
    public struct Certificates: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
    }
}

extension Microsoft.Azure.KeyVault.Path.Pages {
    public var certificates: Microsoft.Azure.KeyVault.Path.Pages.Certificates { .init(contract: contract) }
}

extension Microsoft.Azure.KeyVault.Path.Pages.Certificates {
    public func list(url: IETF.RFC.`3986`.URI) async throws(Microsoft.Azure.KeyVault.Failure) -> Microsoft.Azure.KeyVault.CertificateListResult {
        try await self.contract.pages.certificates.list(url: url)
    }
}
