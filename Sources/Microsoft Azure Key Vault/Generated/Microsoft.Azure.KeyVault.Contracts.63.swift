public import IETF_RFC_3986
public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.KeyVault.Path.Pages {
    public struct Issuers: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
    }
}

extension Microsoft.Azure.KeyVault.Path.Pages {
    public var issuers: Microsoft.Azure.KeyVault.Path.Pages.Issuers { .init(contract: contract) }
}

extension Microsoft.Azure.KeyVault.Path.Pages.Issuers {
    public func list(url: IETF.RFC.`3986`.URI) async throws(Microsoft.Azure.KeyVault.Failure) -> Microsoft.Azure.KeyVault.CertificateIssuerListResult {
        try await self.contract.pages.issuers.list(url: url)
    }
}
