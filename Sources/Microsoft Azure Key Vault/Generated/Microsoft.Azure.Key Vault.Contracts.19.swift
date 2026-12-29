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
    public struct Certificates: Certificates.Interface, Sendable {
        public protocol Interface {
            var pending: MicrosoftAzureKeyVaultContracts.API.Certificates.Pending { get }
            var policy: MicrosoftAzureKeyVaultContracts.API.Certificates.Policy { get }
            var versions: MicrosoftAzureKeyVaultContracts.API.Certificates.Versions { get }
            var contacts: MicrosoftAzureKeyVaultContracts.API.Certificates.Contacts { get }
            var issuers: MicrosoftAzureKeyVaultContracts.API.Certificates.Issuers { get }
            var restore: MicrosoftAzureKeyVaultContracts.API.Certificates.Restore { get }
            func list(
                _ query: MicrosoftAzureKeyVaultContracts.API.Certificates.Request.ListQuery
            ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.CertificateListResult
            func get(certificateName: String) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.CertificateBundle
            func delete(certificateName: String) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.DeletedCertificateBundle
            func get(certificateName: String, certificateVersion: String) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.CertificateBundle
            func update(
                certificateName: String,
                certificateVersion: String,
                _ request: MicrosoftAzureKeyVaultContracts.API.Certificates.Request.Update
            ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.CertificateBundle
            func backup(certificateName: String) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.BackupCertificateResult
            func create(
                certificateName: String,
                _ request: MicrosoftAzureKeyVaultContracts.API.Certificates.Request.Create
            ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.CertificateOperation
            func `import`(
                certificateName: String,
                _ request: MicrosoftAzureKeyVaultContracts.API.Certificates.Request.Import
            ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.CertificateBundle
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Certificates: HTTP.Interface {}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "certificates"
        HTTP.Query.Pair("api-version", "2026-04-01")
        HTTP.Query.form(MicrosoftAzureKeyVaultContracts.API.Certificates.Request.ListQuery.self)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.GetCertificateName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("certificates/contacts", "certificates/issuers")
        "certificates"
        \.certificateName
        HTTP.Query.Pair("api-version", "2026-04-01")
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("certificates/contacts")
        "certificates"
        \.certificateName
        HTTP.Query.Pair("api-version", "2026-04-01")
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.GetCertificateNameCertificateVersion: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("certificates/issuers/{}", "certificates/{}/pending", "certificates/{}/policy", "certificates/{}/versions")
        "certificates"
        \.certificateName
        \.certificateVersion
        HTTP.Query.Pair("api-version", "2026-04-01")
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        HTTP.Segments.Except("certificates/issuers/{}", "certificates/{}/pending", "certificates/{}/policy")
        "certificates"
        \.certificateName
        \.certificateVersion
        HTTP.Query.Pair("api-version", "2026-04-01")
        HTTP.Body.json(MicrosoftAzureKeyVaultContracts.API.Certificates.Request.Update.self)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Backup: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "certificates"
        \.certificateName
        "backup"
        HTTP.Query.Pair("api-version", "2026-04-01")
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "certificates"
        \.certificateName
        "create"
        HTTP.Query.Pair("api-version", "2026-04-01")
        HTTP.Body.json(MicrosoftAzureKeyVaultContracts.API.Certificates.Request.Create.self)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Import: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "certificates"
        \.certificateName
        "import"
        HTTP.Query.Pair("api-version", "2026-04-01")
        HTTP.Body.json(MicrosoftAzureKeyVaultContracts.API.Certificates.Request.Import.self)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Certificates {
    public enum Request {}
}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var maxresults: Int32?
        @Named("includePending")
        public var includePending: Bool?

        public init(maxresults: Int32? = nil, includePending: Bool? = nil) {
            self.maxresults = maxresults
            self.includePending = includePending
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var policy: Microsoft.Azure.`Key Vault`.CertificatePolicy?
        public var attributes: Microsoft.Azure.`Key Vault`.CertificateAttributes?
        public var tags: [String: String]?

        public init(policy: Microsoft.Azure.`Key Vault`.CertificatePolicy? = nil, attributes: Microsoft.Azure.`Key Vault`.CertificateAttributes? = nil, tags: [String: String]? = nil) {
            self.policy = policy
            self.attributes = attributes
            self.tags = tags
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var policy: Microsoft.Azure.`Key Vault`.CertificatePolicy?
        public var attributes: Microsoft.Azure.`Key Vault`.CertificateAttributes?
        public var tags: [String: String]?
        @Named("preserveCertOrder")
        public var preserveCertOrder: Bool?

        public init(
            policy: Microsoft.Azure.`Key Vault`.CertificatePolicy? = nil,
            attributes: Microsoft.Azure.`Key Vault`.CertificateAttributes? = nil,
            tags: [String: String]? = nil,
            preserveCertOrder: Bool? = nil
        ) {
            self.policy = policy
            self.attributes = attributes
            self.tags = tags
            self.preserveCertOrder = preserveCertOrder
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Import: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var pwd: String?
        public var policy: Microsoft.Azure.`Key Vault`.CertificatePolicy?
        public var attributes: Microsoft.Azure.`Key Vault`.CertificateAttributes?
        public var tags: [String: String]?
        @Named("preserveCertOrder")
        public var preserveCertOrder: Bool?

        public init(
            value: String,
            pwd: String? = nil,
            policy: Microsoft.Azure.`Key Vault`.CertificatePolicy? = nil,
            attributes: Microsoft.Azure.`Key Vault`.CertificateAttributes? = nil,
            tags: [String: String]? = nil,
            preserveCertOrder: Bool? = nil
        ) {
            self.value = value
            self.pwd = pwd
            self.policy = policy
            self.attributes = attributes
            self.tags = tags
            self.preserveCertOrder = preserveCertOrder
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Certificates.Request.Import: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "value": "hidden",
                "pwd": pwd.map { _ in "hidden" } as Any,
                "policy": policy as Any,
                "attributes": attributes as Any,
                "tags": tags as Any,
                "preserveCertOrder": preserveCertOrder as Any,
            ],
            displayStyle: .struct
        )
    }
}
