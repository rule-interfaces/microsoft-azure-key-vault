import Coder_Macros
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

extension MicrosoftAzureKeyVaultContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Secrets: Secrets.Interface, Sendable {
        public protocol Interface {
            var versions: MicrosoftAzureKeyVaultContracts.API.Secrets.Versions { get }
            var restore: MicrosoftAzureKeyVaultContracts.API.Secrets.Restore { get }
            func list(_ query: MicrosoftAzureKeyVaultContracts.API.Secrets.Request.ListQuery) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.SecretListResult
            func get(
                secretName: String,
                _ query: MicrosoftAzureKeyVaultContracts.API.Secrets.Request.GetSecretNameQuery
            ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.SecretBundle
            func set(
                secretName: String,
                _ request: MicrosoftAzureKeyVaultContracts.API.Secrets.Request.Set
            ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.SecretBundle
            func delete(secretName: String) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.DeletedSecretBundle
            func get(
                secretName: String,
                secretVersion: String,
                _ query: MicrosoftAzureKeyVaultContracts.API.Secrets.Request.GetSecretNameSecretVersionQuery
            ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.SecretBundle
            func update(
                secretName: String,
                secretVersion: String,
                _ request: MicrosoftAzureKeyVaultContracts.API.Secrets.Request.Update
            ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.SecretBundle
            func backup(secretName: String) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.BackupSecretResult
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Secrets: HTTP.Interface {}

extension MicrosoftAzureKeyVaultContracts.API.Secrets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "secrets"
        HTTP.Query.Pair("api-version", "2026-04-01")
        HTTP.Query.form(MicrosoftAzureKeyVaultContracts.API.Secrets.Request.ListQuery.self)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Secrets.GetSecretNameQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "secrets"
        \.secretName
        HTTP.Query.Pair("api-version", "2026-04-01")
        HTTP.Query.form(MicrosoftAzureKeyVaultContracts.API.Secrets.Request.GetSecretNameQuery.self)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Secrets.Set: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "secrets"
        \.secretName
        HTTP.Query.Pair("api-version", "2026-04-01")
        HTTP.Body.json(MicrosoftAzureKeyVaultContracts.API.Secrets.Request.Set.self)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Secrets.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "secrets"
        \.secretName
        HTTP.Query.Pair("api-version", "2026-04-01")
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Secrets.GetSecretNameSecretVersion: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("secrets/{}/versions")
        "secrets"
        \.secretName
        \.secretVersion
        HTTP.Query.Pair("api-version", "2026-04-01")
        HTTP.Query.form(MicrosoftAzureKeyVaultContracts.API.Secrets.Request.GetSecretNameSecretVersionQuery.self)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Secrets.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "secrets"
        \.secretName
        \.secretVersion
        HTTP.Query.Pair("api-version", "2026-04-01")
        HTTP.Body.json(MicrosoftAzureKeyVaultContracts.API.Secrets.Request.Update.self)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Secrets.Backup: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "secrets"
        \.secretName
        "backup"
        HTTP.Query.Pair("api-version", "2026-04-01")
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Secrets {
    public enum Request {}
}

extension MicrosoftAzureKeyVaultContracts.API.Secrets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var maxresults: Int32?

        public init(maxresults: Int32? = nil) {
            self.maxresults = maxresults
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Secrets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetSecretNameQuery: Hashable, Sendable, Form.Coded {
        @Named("outContentType")
        public var outContentType: String?

        public init(outContentType: String? = nil) {
            self.outContentType = outContentType
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Secrets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Set: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var tags: [String: String]?
        @Named("contentType")
        public var contentType: String?
        public var attributes: Microsoft.Azure.`Key Vault`.SecretAttributes?

        public init(value: String, tags: [String: String]? = nil, contentType: String? = nil, attributes: Microsoft.Azure.`Key Vault`.SecretAttributes? = nil) {
            self.value = value
            self.tags = tags
            self.contentType = contentType
            self.attributes = attributes
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Secrets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetSecretNameSecretVersionQuery: Hashable, Sendable, Form.Coded {
        @Named("outContentType")
        public var outContentType: MicrosoftAzureKeyVaultContracts.API.Secrets.Request.GetSecretNameSecretVersionQuery.OutContentType?

        public init(outContentType: MicrosoftAzureKeyVaultContracts.API.Secrets.Request.GetSecretNameSecretVersionQuery.OutContentType? = nil) {
            self.outContentType = outContentType
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Secrets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("contentType")
        public var contentType: String?
        public var attributes: Microsoft.Azure.`Key Vault`.SecretAttributes?
        public var tags: [String: String]?

        public init(contentType: String? = nil, attributes: Microsoft.Azure.`Key Vault`.SecretAttributes? = nil, tags: [String: String]? = nil) {
            self.contentType = contentType
            self.attributes = attributes
            self.tags = tags
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Secrets.Request.Set: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "value": "hidden",
                "tags": tags as Any,
                "contentType": contentType as Any,
                "attributes": attributes as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Secrets.Request.GetSecretNameSecretVersionQuery.OutContentType {
    public var description: String { rawValue }
}

extension MicrosoftAzureKeyVaultContracts.API.Secrets.Request.GetSecretNameSecretVersionQuery {
    public enum OutContentType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case applicationXPkcs12 = "application/x-pkcs12"
        case applicationXPemFile = "application/x-pem-file"
    }
}
