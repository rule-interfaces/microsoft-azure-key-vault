public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.`Key Vault`.Path {
    public struct Pages: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
    }
}

extension Microsoft.Azure.`Key Vault`.Path {
    public var pages: Microsoft.Azure.`Key Vault`.Path.Pages { .init(contract: contract) }
}
