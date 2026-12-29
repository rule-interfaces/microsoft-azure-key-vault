public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Microsoft_Azure_Key_Vault_Types

extension MicrosoftAzureKeyVaultContracts.API.Certificates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Issuers: Issuers.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: MicrosoftAzureKeyVaultContracts.API.Certificates.Issuers.Request.ListQuery
            ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.CertificateIssuerListResult
            func get(issuerName: String) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.IssuerBundle
            func set(
                issuerName: String,
                _ request: MicrosoftAzureKeyVaultContracts.API.Certificates.Issuers.Request.Set
            ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.IssuerBundle
            func update(
                issuerName: String,
                _ request: MicrosoftAzureKeyVaultContracts.API.Certificates.Issuers.Request.Update
            ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.IssuerBundle
            func delete(issuerName: String) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.IssuerBundle
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Issuers: HTTP.Interface {}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Issuers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "certificates/issuers"
        HTTP.Query.Pair("api-version", "2026-04-01")
        HTTP.Query.form(MicrosoftAzureKeyVaultContracts.API.Certificates.Issuers.Request.ListQuery.self)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Issuers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "certificates/issuers"
        \.issuerName
        HTTP.Query.Pair("api-version", "2026-04-01")
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Issuers.Set: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "certificates/issuers"
        \.issuerName
        HTTP.Query.Pair("api-version", "2026-04-01")
        HTTP.Body.json(MicrosoftAzureKeyVaultContracts.API.Certificates.Issuers.Request.Set.self)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Issuers.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "certificates/issuers"
        \.issuerName
        HTTP.Query.Pair("api-version", "2026-04-01")
        HTTP.Body.json(MicrosoftAzureKeyVaultContracts.API.Certificates.Issuers.Request.Update.self)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Issuers.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "certificates/issuers"
        \.issuerName
        HTTP.Query.Pair("api-version", "2026-04-01")
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Issuers {
    public enum Request {}
}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Issuers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var maxresults: Int32?

        public init(maxresults: Int32? = nil) {
            self.maxresults = maxresults
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Issuers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Set: Hashable, Sendable, JSON.Coded {
        public var provider: String
        public var credentials: Microsoft.Azure.`Key Vault`.IssuerCredentials?
        public var orgDetails: Microsoft.Azure.`Key Vault`.OrganizationDetails?
        public var attributes: Microsoft.Azure.`Key Vault`.IssuerAttributes?

        public init(
            provider: String,
            credentials: Microsoft.Azure.`Key Vault`.IssuerCredentials? = nil,
            orgDetails: Microsoft.Azure.`Key Vault`.OrganizationDetails? = nil,
            attributes: Microsoft.Azure.`Key Vault`.IssuerAttributes? = nil
        ) {
            self.provider = provider
            self.credentials = credentials
            self.orgDetails = orgDetails
            self.attributes = attributes
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Issuers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var provider: String?
        public var credentials: Microsoft.Azure.`Key Vault`.IssuerCredentials?
        public var orgDetails: Microsoft.Azure.`Key Vault`.OrganizationDetails?
        public var attributes: Microsoft.Azure.`Key Vault`.IssuerAttributes?

        public init(
            provider: String? = nil,
            credentials: Microsoft.Azure.`Key Vault`.IssuerCredentials? = nil,
            orgDetails: Microsoft.Azure.`Key Vault`.OrganizationDetails? = nil,
            attributes: Microsoft.Azure.`Key Vault`.IssuerAttributes? = nil
        ) {
            self.provider = provider
            self.credentials = credentials
            self.orgDetails = orgDetails
            self.attributes = attributes
        }
    }
}
