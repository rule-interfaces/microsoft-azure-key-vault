public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.KeyVault.Path.Certificates {
    public struct Contacts: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
    }
}

extension Microsoft.Azure.KeyVault.Path.Certificates {
    public var contacts: Microsoft.Azure.KeyVault.Path.Certificates.Contacts { .init(contract: contract) }
}

extension Microsoft.Azure.KeyVault.Path.Certificates.Contacts {
    public func get() async throws(Microsoft.Azure.KeyVault.Failure) -> Microsoft.Azure.KeyVault.Contacts { try await self.contract.certificates.contacts.get() }

    public func set(id: String? = nil, contacts: [Microsoft.Azure.KeyVault.Contact]? = nil) async throws(Microsoft.Azure.KeyVault.Failure) -> Microsoft.Azure.KeyVault.Contacts {
        try await self.contract.certificates.contacts.set(MicrosoftAzureKeyVaultContracts.API.Certificates.Contacts.Request.Set(id: id, contacts: contacts))
    }

    public func delete() async throws(Microsoft.Azure.KeyVault.Failure) -> Microsoft.Azure.KeyVault.Contacts { try await self.contract.certificates.contacts.delete() }
}
