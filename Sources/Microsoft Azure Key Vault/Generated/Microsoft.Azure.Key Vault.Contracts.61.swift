public import IETF_RFC_3986
public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.`Key Vault`.Path.Pages {
    public struct DeletedKeys: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
    }
}

extension Microsoft.Azure.`Key Vault`.Path.Pages {
    public var deletedKeys: Microsoft.Azure.`Key Vault`.Path.Pages.DeletedKeys { .init(contract: contract) }
}

extension Microsoft.Azure.`Key Vault`.Path.Pages.DeletedKeys {
    public func list(url: IETF.RFC.`3986`.URI) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.DeletedKeyListResult {
        try await self.contract.pages.deletedKeys.list(url: url)
    }
}
