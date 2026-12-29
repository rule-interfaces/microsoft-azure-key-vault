public import IETF_RFC_3986
public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.`Key Vault`.Path.Pages {
    public struct DeletedSecrets: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
    }
}

extension Microsoft.Azure.`Key Vault`.Path.Pages {
    public var deletedSecrets: Microsoft.Azure.`Key Vault`.Path.Pages.DeletedSecrets { .init(contract: contract) }
}

extension Microsoft.Azure.`Key Vault`.Path.Pages.DeletedSecrets {
    public func list(url: IETF.RFC.`3986`.URI) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.DeletedSecretListResult {
        try await self.contract.pages.deletedSecrets.list(url: url)
    }
}
