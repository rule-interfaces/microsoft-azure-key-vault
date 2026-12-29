public import IETF_RFC_3986
public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.`Key Vault`.Path.Pages {
    public struct Keys: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
    }
}

extension Microsoft.Azure.`Key Vault`.Path.Pages {
    public var keys: Microsoft.Azure.`Key Vault`.Path.Pages.Keys { .init(contract: contract) }
}

extension Microsoft.Azure.`Key Vault`.Path.Pages.Keys {
    public func list(url: IETF.RFC.`3986`.URI) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.KeyListResult { try await self.contract.pages.keys.list(url: url) }
}
