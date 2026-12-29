public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.`Key Vault`.Path.Certificates {
    public struct Contacts: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
    }
}

extension Microsoft.Azure.`Key Vault`.Path.Certificates {
    public var contacts: Microsoft.Azure.`Key Vault`.Path.Certificates.Contacts { .init(contract: contract) }
}

extension Microsoft.Azure.`Key Vault`.Path.Certificates.Contacts {
    public func get() async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.Contacts { try await self.contract.certificates.contacts.get() }

    public func set(id: String? = nil, contacts: [Microsoft.Azure.`Key Vault`.Contact]? = nil) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.Contacts {
        try await self.contract.certificates.contacts.set(MicrosoftAzureKeyVaultContracts.API.Certificates.Contacts.Request.Set(id: id, contacts: contacts))
    }

    public func delete() async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.Contacts { try await self.contract.certificates.contacts.delete() }
}
