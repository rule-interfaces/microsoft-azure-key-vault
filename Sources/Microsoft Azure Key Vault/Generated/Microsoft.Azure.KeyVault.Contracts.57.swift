public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.KeyVault.Path {
    public struct Pages: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
    }
}

extension Microsoft.Azure.KeyVault.Path {
    public var pages: Microsoft.Azure.KeyVault.Path.Pages { .init(contract: contract) }
}
