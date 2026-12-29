public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.`Key Vault` {
    public struct Path: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API

        public init(_ api: MicrosoftAzureKeyVaultContracts.API) { contract = api }
    }
}
