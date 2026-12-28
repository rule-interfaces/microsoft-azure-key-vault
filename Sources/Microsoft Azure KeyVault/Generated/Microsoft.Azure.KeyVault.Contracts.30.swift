public import Microsoft_Azure_KeyVault_Types

extension Microsoft.Azure.KeyVault {
    public struct Path: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API

        public init(_ api: MicrosoftAzureKeyVaultContracts.API) { contract = api }
    }
}
