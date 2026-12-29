public import IETF_RFC_4648
public import Microsoft_Azure_Key_Vault_Types

extension Microsoft.Azure.KeyVault.Path.Certificates.Item.Pending {
    public struct Merge: Sendable {
        package let contract: MicrosoftAzureKeyVaultContracts.API
        package let certificateName: String
    }
}

extension Microsoft.Azure.KeyVault.Path.Certificates.Item.Pending {
    public var merge: Microsoft.Azure.KeyVault.Path.Certificates.Item.Pending.Merge { .init(contract: contract, certificateName: certificateName) }
}

extension Microsoft.Azure.KeyVault.Path.Certificates.Item.Pending.Merge {
    public func create(
        x5c: [IETF.RFC.`4648`.Base64.Bytes],
        attributes: Microsoft.Azure.KeyVault.CertificateAttributes? = nil,
        tags: [String: String]? = nil
    ) async throws(Microsoft.Azure.KeyVault.Failure) -> Microsoft.Azure.KeyVault.CertificateBundle {
        try await self.contract.certificates.pending.merge.create(
            certificateName: self.certificateName,
            MicrosoftAzureKeyVaultContracts.API.Certificates.Pending.Merge.Request.Create(x5c: x5c, attributes: attributes, tags: tags)
        )
    }
}
