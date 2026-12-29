import Coder_Macros
public import Form
import Form_IETF_RFC_4648
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_4648
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros
public import Microsoft_Azure_Key_Vault_Types

extension MicrosoftAzureKeyVaultContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Keys: Keys.Interface, Sendable {
        public protocol Interface {
            var attestation: MicrosoftAzureKeyVaultContracts.API.Keys.Attestation { get }
            var rotationPolicy: MicrosoftAzureKeyVaultContracts.API.Keys.RotationPolicy { get }
            var versions: MicrosoftAzureKeyVaultContracts.API.Keys.Versions { get }
            var restore: MicrosoftAzureKeyVaultContracts.API.Keys.Restore { get }
            func list(_ query: MicrosoftAzureKeyVaultContracts.API.Keys.Request.ListQuery) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.KeyListResult
            func get(keyName: String) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.KeyBundle
            func `import`(
                keyName: String,
                _ request: MicrosoftAzureKeyVaultContracts.API.Keys.Request.Import
            ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.KeyBundle
            func delete(keyName: String) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.DeletedKeyBundle
            func get(keyName: String, keyVersion: String) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.KeyBundle
            func update(
                keyName: String,
                keyVersion: String,
                _ request: MicrosoftAzureKeyVaultContracts.API.Keys.Request.Update
            ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.KeyBundle
            func decrypt(
                keyName: String,
                keyVersion: String,
                _ request: MicrosoftAzureKeyVaultContracts.API.Keys.Request.Decrypt
            ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.KeyOperationResult
            func encrypt(
                keyName: String,
                keyVersion: String,
                _ request: MicrosoftAzureKeyVaultContracts.API.Keys.Request.Encrypt
            ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.KeyOperationResult
            func release(
                keyName: String,
                keyVersion: String,
                _ request: MicrosoftAzureKeyVaultContracts.API.Keys.Request.Release
            ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.KeyReleaseResult
            func secureUnwrapKey(
                keyName: String,
                keyVersion: String,
                _ request: MicrosoftAzureKeyVaultContracts.API.Keys.Request.SecureUnwrapKey
            ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.SecureKeyOperationResult
            func secureWrapKey(
                keyName: String,
                keyVersion: String,
                _ request: MicrosoftAzureKeyVaultContracts.API.Keys.Request.SecureWrapKey
            ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.SecureKeyOperationResult
            func sign(
                keyName: String,
                keyVersion: String,
                _ request: MicrosoftAzureKeyVaultContracts.API.Keys.Request.Sign
            ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.KeyOperationResult
            func unwrapKey(
                keyName: String,
                keyVersion: String,
                _ request: MicrosoftAzureKeyVaultContracts.API.Keys.Request.UnwrapKey
            ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.KeyOperationResult
            func verify(
                keyName: String,
                keyVersion: String,
                _ request: MicrosoftAzureKeyVaultContracts.API.Keys.Request.Verify
            ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.KeyVerifyResult
            func wrapKey(
                keyName: String,
                keyVersion: String,
                _ request: MicrosoftAzureKeyVaultContracts.API.Keys.Request.WrapKey
            ) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.KeyOperationResult
            func backup(keyName: String) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.BackupKeyResult
            func create(keyName: String, _ request: MicrosoftAzureKeyVaultContracts.API.Keys.Request.Create) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.KeyBundle
            func rotate(keyName: String) async throws(Microsoft.Azure.`Key Vault`.Failure) -> Microsoft.Azure.`Key Vault`.KeyBundle
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys: HTTP.Interface {}

extension MicrosoftAzureKeyVaultContracts.API.Keys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "keys"
        HTTP.Query.Pair("api-version", "2026-04-01")
        HTTP.Query.form(MicrosoftAzureKeyVaultContracts.API.Keys.Request.ListQuery.self)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.GetKeyName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "keys"
        \.keyName
        HTTP.Query.Pair("api-version", "2026-04-01")
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Import: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "keys"
        \.keyName
        HTTP.Query.Pair("api-version", "2026-04-01")
        HTTP.Body.json(MicrosoftAzureKeyVaultContracts.API.Keys.Request.Import.self)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "keys"
        \.keyName
        HTTP.Query.Pair("api-version", "2026-04-01")
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.GetKeyNameKeyVersion: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("keys/{}/rotationpolicy", "keys/{}/versions")
        "keys"
        \.keyName
        \.keyVersion
        HTTP.Query.Pair("api-version", "2026-04-01")
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "keys"
        \.keyName
        \.keyVersion
        HTTP.Query.Pair("api-version", "2026-04-01")
        HTTP.Body.json(MicrosoftAzureKeyVaultContracts.API.Keys.Request.Update.self)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Decrypt: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "keys"
        \.keyName
        \.keyVersion
        "decrypt"
        HTTP.Query.Pair("api-version", "2026-04-01")
        HTTP.Body.json(MicrosoftAzureKeyVaultContracts.API.Keys.Request.Decrypt.self)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Encrypt: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "keys"
        \.keyName
        \.keyVersion
        "encrypt"
        HTTP.Query.Pair("api-version", "2026-04-01")
        HTTP.Body.json(MicrosoftAzureKeyVaultContracts.API.Keys.Request.Encrypt.self)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Release: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "keys"
        \.keyName
        \.keyVersion
        "release"
        HTTP.Query.Pair("api-version", "2026-04-01")
        HTTP.Body.json(MicrosoftAzureKeyVaultContracts.API.Keys.Request.Release.self)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.SecureUnwrapKey: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "keys"
        \.keyName
        \.keyVersion
        "secureunwrapkey"
        HTTP.Query.Pair("api-version", "2026-04-01")
        HTTP.Body.json(MicrosoftAzureKeyVaultContracts.API.Keys.Request.SecureUnwrapKey.self)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.SecureWrapKey: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "keys"
        \.keyName
        \.keyVersion
        "securewrapkey"
        HTTP.Query.Pair("api-version", "2026-04-01")
        HTTP.Body.json(MicrosoftAzureKeyVaultContracts.API.Keys.Request.SecureWrapKey.self)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Sign: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "keys"
        \.keyName
        \.keyVersion
        "sign"
        HTTP.Query.Pair("api-version", "2026-04-01")
        HTTP.Body.json(MicrosoftAzureKeyVaultContracts.API.Keys.Request.Sign.self)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.UnwrapKey: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "keys"
        \.keyName
        \.keyVersion
        "unwrapkey"
        HTTP.Query.Pair("api-version", "2026-04-01")
        HTTP.Body.json(MicrosoftAzureKeyVaultContracts.API.Keys.Request.UnwrapKey.self)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Verify: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "keys"
        \.keyName
        \.keyVersion
        "verify"
        HTTP.Query.Pair("api-version", "2026-04-01")
        HTTP.Body.json(MicrosoftAzureKeyVaultContracts.API.Keys.Request.Verify.self)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.WrapKey: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "keys"
        \.keyName
        \.keyVersion
        "wrapkey"
        HTTP.Query.Pair("api-version", "2026-04-01")
        HTTP.Body.json(MicrosoftAzureKeyVaultContracts.API.Keys.Request.WrapKey.self)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Backup: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "keys"
        \.keyName
        "backup"
        HTTP.Query.Pair("api-version", "2026-04-01")
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "keys"
        \.keyName
        "create"
        HTTP.Query.Pair("api-version", "2026-04-01")
        HTTP.Body.json(MicrosoftAzureKeyVaultContracts.API.Keys.Request.Create.self)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Rotate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "keys"
        \.keyName
        "rotate"
        HTTP.Query.Pair("api-version", "2026-04-01")
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys {
    public enum Request {}
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var maxresults: Int32?

        public init(maxresults: Int32? = nil) {
            self.maxresults = maxresults
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Import: Hashable, Sendable, JSON.Coded {
        public var key: Microsoft.Azure.`Key Vault`.JsonWebKey
        @Named("Hsm")
        public var hsm: Bool?
        public var attributes: Microsoft.Azure.`Key Vault`.KeyAttributes?
        public var tags: [String: String]?
        public var releasePolicy: Microsoft.Azure.`Key Vault`.KeyReleasePolicy?

        public init(
            key: Microsoft.Azure.`Key Vault`.JsonWebKey,
            hsm: Bool? = nil,
            attributes: Microsoft.Azure.`Key Vault`.KeyAttributes? = nil,
            tags: [String: String]? = nil,
            releasePolicy: Microsoft.Azure.`Key Vault`.KeyReleasePolicy? = nil
        ) {
            self.key = key
            self.hsm = hsm
            self.attributes = attributes
            self.tags = tags
            self.releasePolicy = releasePolicy
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var keyOps: [MicrosoftAzureKeyVaultContracts.API.Keys.Request.Update.KeyOps]?
        public var attributes: Microsoft.Azure.`Key Vault`.KeyAttributes?
        public var tags: [String: String]?
        public var releasePolicy: Microsoft.Azure.`Key Vault`.KeyReleasePolicy?

        public init(
            keyOps: [MicrosoftAzureKeyVaultContracts.API.Keys.Request.Update.KeyOps]? = nil,
            attributes: Microsoft.Azure.`Key Vault`.KeyAttributes? = nil,
            tags: [String: String]? = nil,
            releasePolicy: Microsoft.Azure.`Key Vault`.KeyReleasePolicy? = nil
        ) {
            self.keyOps = keyOps
            self.attributes = attributes
            self.tags = tags
            self.releasePolicy = releasePolicy
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Decrypt: Hashable, Sendable, JSON.Coded {
        public var alg: MicrosoftAzureKeyVaultContracts.API.Keys.Request.Decrypt.Alg
        public var value: IETF.RFC.`4648`.Base64.URL.Unpadded
        public var iv: IETF.RFC.`4648`.Base64.URL.Unpadded?
        public var aad: IETF.RFC.`4648`.Base64.URL.Unpadded?
        public var tag: IETF.RFC.`4648`.Base64.URL.Unpadded?

        public init(
            alg: MicrosoftAzureKeyVaultContracts.API.Keys.Request.Decrypt.Alg,
            value: IETF.RFC.`4648`.Base64.URL.Unpadded,
            iv: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil,
            aad: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil,
            tag: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil
        ) {
            self.alg = alg
            self.value = value
            self.iv = iv
            self.aad = aad
            self.tag = tag
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Encrypt: Hashable, Sendable, JSON.Coded {
        public var alg: MicrosoftAzureKeyVaultContracts.API.Keys.Request.Encrypt.Alg
        public var value: IETF.RFC.`4648`.Base64.URL.Unpadded
        public var iv: IETF.RFC.`4648`.Base64.URL.Unpadded?
        public var aad: IETF.RFC.`4648`.Base64.URL.Unpadded?
        public var tag: IETF.RFC.`4648`.Base64.URL.Unpadded?

        public init(
            alg: MicrosoftAzureKeyVaultContracts.API.Keys.Request.Encrypt.Alg,
            value: IETF.RFC.`4648`.Base64.URL.Unpadded,
            iv: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil,
            aad: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil,
            tag: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil
        ) {
            self.alg = alg
            self.value = value
            self.iv = iv
            self.aad = aad
            self.tag = tag
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Release: Hashable, Sendable, JSON.Coded {
        public var target: String
        public var nonce: String?
        public var enc: MicrosoftAzureKeyVaultContracts.API.Keys.Request.Release.Enc?

        public init(target: String, nonce: String? = nil, enc: MicrosoftAzureKeyVaultContracts.API.Keys.Request.Release.Enc? = nil) {
            self.target = target
            self.nonce = nonce
            self.enc = enc
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecureUnwrapKey: Hashable, Sendable, JSON.Coded {
        public var alg: MicrosoftAzureKeyVaultContracts.API.Keys.Request.SecureUnwrapKey.Alg
        public var value: IETF.RFC.`4648`.Base64.URL.Unpadded
        public var target: String

        public init(alg: MicrosoftAzureKeyVaultContracts.API.Keys.Request.SecureUnwrapKey.Alg, value: IETF.RFC.`4648`.Base64.URL.Unpadded, target: String) {
            self.alg = alg
            self.value = value
            self.target = target
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecureWrapKey: Hashable, Sendable, JSON.Coded {
        public var alg: MicrosoftAzureKeyVaultContracts.API.Keys.Request.SecureWrapKey.Alg

        public init(alg: MicrosoftAzureKeyVaultContracts.API.Keys.Request.SecureWrapKey.Alg) {
            self.alg = alg
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sign: Hashable, Sendable, JSON.Coded {
        public var alg: MicrosoftAzureKeyVaultContracts.API.Keys.Request.Sign.Alg
        public var value: IETF.RFC.`4648`.Base64.URL.Unpadded

        public init(alg: MicrosoftAzureKeyVaultContracts.API.Keys.Request.Sign.Alg, value: IETF.RFC.`4648`.Base64.URL.Unpadded) {
            self.alg = alg
            self.value = value
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnwrapKey: Hashable, Sendable, JSON.Coded {
        public var alg: MicrosoftAzureKeyVaultContracts.API.Keys.Request.UnwrapKey.Alg
        public var value: IETF.RFC.`4648`.Base64.URL.Unpadded
        public var iv: IETF.RFC.`4648`.Base64.URL.Unpadded?
        public var aad: IETF.RFC.`4648`.Base64.URL.Unpadded?
        public var tag: IETF.RFC.`4648`.Base64.URL.Unpadded?

        public init(
            alg: MicrosoftAzureKeyVaultContracts.API.Keys.Request.UnwrapKey.Alg,
            value: IETF.RFC.`4648`.Base64.URL.Unpadded,
            iv: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil,
            aad: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil,
            tag: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil
        ) {
            self.alg = alg
            self.value = value
            self.iv = iv
            self.aad = aad
            self.tag = tag
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Verify: Hashable, Sendable, JSON.Coded {
        public var alg: MicrosoftAzureKeyVaultContracts.API.Keys.Request.Verify.Alg
        public var digest: IETF.RFC.`4648`.Base64.URL.Unpadded
        public var value: IETF.RFC.`4648`.Base64.URL.Unpadded

        public init(alg: MicrosoftAzureKeyVaultContracts.API.Keys.Request.Verify.Alg, digest: IETF.RFC.`4648`.Base64.URL.Unpadded, value: IETF.RFC.`4648`.Base64.URL.Unpadded) {
            self.alg = alg
            self.digest = digest
            self.value = value
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WrapKey: Hashable, Sendable, JSON.Coded {
        public var alg: MicrosoftAzureKeyVaultContracts.API.Keys.Request.WrapKey.Alg
        public var value: IETF.RFC.`4648`.Base64.URL.Unpadded
        public var iv: IETF.RFC.`4648`.Base64.URL.Unpadded?
        public var aad: IETF.RFC.`4648`.Base64.URL.Unpadded?
        public var tag: IETF.RFC.`4648`.Base64.URL.Unpadded?

        public init(
            alg: MicrosoftAzureKeyVaultContracts.API.Keys.Request.WrapKey.Alg,
            value: IETF.RFC.`4648`.Base64.URL.Unpadded,
            iv: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil,
            aad: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil,
            tag: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil
        ) {
            self.alg = alg
            self.value = value
            self.iv = iv
            self.aad = aad
            self.tag = tag
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var kty: MicrosoftAzureKeyVaultContracts.API.Keys.Request.Create.Kty
        public var keySize: Int32?
        public var publicExponent: Int32?
        public var keyOps: [MicrosoftAzureKeyVaultContracts.API.Keys.Request.Create.KeyOps]?
        public var attributes: Microsoft.Azure.`Key Vault`.KeyAttributes?
        public var tags: [String: String]?
        public var crv: MicrosoftAzureKeyVaultContracts.API.Keys.Request.Create.Crv?
        public var releasePolicy: Microsoft.Azure.`Key Vault`.KeyReleasePolicy?

        public init(
            kty: MicrosoftAzureKeyVaultContracts.API.Keys.Request.Create.Kty,
            keySize: Int32? = nil,
            publicExponent: Int32? = nil,
            keyOps: [MicrosoftAzureKeyVaultContracts.API.Keys.Request.Create.KeyOps]? = nil,
            attributes: Microsoft.Azure.`Key Vault`.KeyAttributes? = nil,
            tags: [String: String]? = nil,
            crv: MicrosoftAzureKeyVaultContracts.API.Keys.Request.Create.Crv? = nil,
            releasePolicy: Microsoft.Azure.`Key Vault`.KeyReleasePolicy? = nil
        ) {
            self.kty = kty
            self.keySize = keySize
            self.publicExponent = publicExponent
            self.keyOps = keyOps
            self.attributes = attributes
            self.tags = tags
            self.crv = crv
            self.releasePolicy = releasePolicy
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Request.Update.KeyOps {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "encrypt": .encrypt
            case "decrypt": .decrypt
            case "sign": .sign
            case "verify": .verify
            case "wrapKey": .wrapKey
            case "unwrapKey": .unwrapKey
            case "import": .`import`
            case "export": .export
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .encrypt: "encrypt"
        case .decrypt: "decrypt"
        case .sign: "sign"
        case .verify: "verify"
        case .wrapKey: "wrapKey"
        case .unwrapKey: "unwrapKey"
        case .`import`: "import"
        case .export: "export"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Request.Update {
    public enum KeyOps: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case encrypt
        case decrypt
        case sign
        case verify
        case wrapKey
        case unwrapKey
        case `import`
        case export
        case other(String)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Request.Decrypt.Alg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RSA-OAEP": .rsaOaep
            case "RSA-OAEP-256": .rsaOaep256
            case "RSA1_5": .rsa15
            case "A128GCM": .a128gcm
            case "A192GCM": .a192gcm
            case "A256GCM": .a256gcm
            case "A128KW": .a128kw
            case "A192KW": .a192kw
            case "A256KW": .a256kw
            case "A128CBC": .a128cbc
            case "A192CBC": .a192cbc
            case "A256CBC": .a256cbc
            case "A128CBCPAD": .a128cbcpad
            case "A192CBCPAD": .a192cbcpad
            case "A256CBCPAD": .a256cbcpad
            case "CKM_AES_KEY_WRAP": .ckmAesKeyWrap
            case "CKM_AES_KEY_WRAP_PAD": .ckmAesKeyWrapPad
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rsaOaep: "RSA-OAEP"
        case .rsaOaep256: "RSA-OAEP-256"
        case .rsa15: "RSA1_5"
        case .a128gcm: "A128GCM"
        case .a192gcm: "A192GCM"
        case .a256gcm: "A256GCM"
        case .a128kw: "A128KW"
        case .a192kw: "A192KW"
        case .a256kw: "A256KW"
        case .a128cbc: "A128CBC"
        case .a192cbc: "A192CBC"
        case .a256cbc: "A256CBC"
        case .a128cbcpad: "A128CBCPAD"
        case .a192cbcpad: "A192CBCPAD"
        case .a256cbcpad: "A256CBCPAD"
        case .ckmAesKeyWrap: "CKM_AES_KEY_WRAP"
        case .ckmAesKeyWrapPad: "CKM_AES_KEY_WRAP_PAD"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Request.Decrypt {
    public enum Alg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rsaOaep
        case rsaOaep256
        case rsa15
        case a128gcm
        case a192gcm
        case a256gcm
        case a128kw
        case a192kw
        case a256kw
        case a128cbc
        case a192cbc
        case a256cbc
        case a128cbcpad
        case a192cbcpad
        case a256cbcpad
        case ckmAesKeyWrap
        case ckmAesKeyWrapPad
        case other(String)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Request.Decrypt: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "alg": alg as Any,
                "value": "hidden",
                "iv": iv as Any,
                "aad": aad as Any,
                "tag": tag as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Request.Encrypt.Alg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RSA-OAEP": .rsaOaep
            case "RSA-OAEP-256": .rsaOaep256
            case "RSA1_5": .rsa15
            case "A128GCM": .a128gcm
            case "A192GCM": .a192gcm
            case "A256GCM": .a256gcm
            case "A128KW": .a128kw
            case "A192KW": .a192kw
            case "A256KW": .a256kw
            case "A128CBC": .a128cbc
            case "A192CBC": .a192cbc
            case "A256CBC": .a256cbc
            case "A128CBCPAD": .a128cbcpad
            case "A192CBCPAD": .a192cbcpad
            case "A256CBCPAD": .a256cbcpad
            case "CKM_AES_KEY_WRAP": .ckmAesKeyWrap
            case "CKM_AES_KEY_WRAP_PAD": .ckmAesKeyWrapPad
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rsaOaep: "RSA-OAEP"
        case .rsaOaep256: "RSA-OAEP-256"
        case .rsa15: "RSA1_5"
        case .a128gcm: "A128GCM"
        case .a192gcm: "A192GCM"
        case .a256gcm: "A256GCM"
        case .a128kw: "A128KW"
        case .a192kw: "A192KW"
        case .a256kw: "A256KW"
        case .a128cbc: "A128CBC"
        case .a192cbc: "A192CBC"
        case .a256cbc: "A256CBC"
        case .a128cbcpad: "A128CBCPAD"
        case .a192cbcpad: "A192CBCPAD"
        case .a256cbcpad: "A256CBCPAD"
        case .ckmAesKeyWrap: "CKM_AES_KEY_WRAP"
        case .ckmAesKeyWrapPad: "CKM_AES_KEY_WRAP_PAD"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Request.Encrypt {
    public enum Alg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rsaOaep
        case rsaOaep256
        case rsa15
        case a128gcm
        case a192gcm
        case a256gcm
        case a128kw
        case a192kw
        case a256kw
        case a128cbc
        case a192cbc
        case a256cbc
        case a128cbcpad
        case a192cbcpad
        case a256cbcpad
        case ckmAesKeyWrap
        case ckmAesKeyWrapPad
        case other(String)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Request.Encrypt: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "alg": alg as Any,
                "value": "hidden",
                "iv": iv as Any,
                "aad": aad as Any,
                "tag": tag as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Request.Release.Enc {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CKM_RSA_AES_KEY_WRAP": .ckmRsaAesKeyWrap
            case "RSA_AES_KEY_WRAP_256": .rsaAesKeyWrap256
            case "RSA_AES_KEY_WRAP_384": .rsaAesKeyWrap384
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ckmRsaAesKeyWrap: "CKM_RSA_AES_KEY_WRAP"
        case .rsaAesKeyWrap256: "RSA_AES_KEY_WRAP_256"
        case .rsaAesKeyWrap384: "RSA_AES_KEY_WRAP_384"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Request.Release {
    public enum Enc: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ckmRsaAesKeyWrap
        case rsaAesKeyWrap256
        case rsaAesKeyWrap384
        case other(String)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Request.Release: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "target": "hidden",
                "nonce": nonce as Any,
                "enc": enc as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Request.SecureUnwrapKey.Alg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RSA-OAEP-256": .rsaOaep256
            case "A128KW": .a128kw
            case "A192KW": .a192kw
            case "A256KW": .a256kw
            case "A128KWPAD": .a128kwpad
            case "A192KWPAD": .a192kwpad
            case "A256KWPAD": .a256kwpad
            case "CKM_AES_KEY_WRAP": .ckmAesKeyWrap
            case "CKM_AES_KEY_WRAP_PAD": .ckmAesKeyWrapPad
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rsaOaep256: "RSA-OAEP-256"
        case .a128kw: "A128KW"
        case .a192kw: "A192KW"
        case .a256kw: "A256KW"
        case .a128kwpad: "A128KWPAD"
        case .a192kwpad: "A192KWPAD"
        case .a256kwpad: "A256KWPAD"
        case .ckmAesKeyWrap: "CKM_AES_KEY_WRAP"
        case .ckmAesKeyWrapPad: "CKM_AES_KEY_WRAP_PAD"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Request.SecureUnwrapKey {
    public enum Alg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rsaOaep256
        case a128kw
        case a192kw
        case a256kw
        case a128kwpad
        case a192kwpad
        case a256kwpad
        case ckmAesKeyWrap
        case ckmAesKeyWrapPad
        case other(String)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Request.SecureUnwrapKey: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "alg": alg as Any,
                "value": "hidden",
                "target": "hidden",
            ],
            displayStyle: .struct
        )
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Request.SecureWrapKey.Alg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RSA-OAEP-256": .rsaOaep256
            case "A128KW": .a128kw
            case "A192KW": .a192kw
            case "A256KW": .a256kw
            case "A128KWPAD": .a128kwpad
            case "A192KWPAD": .a192kwpad
            case "A256KWPAD": .a256kwpad
            case "CKM_AES_KEY_WRAP": .ckmAesKeyWrap
            case "CKM_AES_KEY_WRAP_PAD": .ckmAesKeyWrapPad
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rsaOaep256: "RSA-OAEP-256"
        case .a128kw: "A128KW"
        case .a192kw: "A192KW"
        case .a256kw: "A256KW"
        case .a128kwpad: "A128KWPAD"
        case .a192kwpad: "A192KWPAD"
        case .a256kwpad: "A256KWPAD"
        case .ckmAesKeyWrap: "CKM_AES_KEY_WRAP"
        case .ckmAesKeyWrapPad: "CKM_AES_KEY_WRAP_PAD"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Request.SecureWrapKey {
    public enum Alg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rsaOaep256
        case a128kw
        case a192kw
        case a256kw
        case a128kwpad
        case a192kwpad
        case a256kwpad
        case ckmAesKeyWrap
        case ckmAesKeyWrapPad
        case other(String)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Request.Sign.Alg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PS256": .ps256
            case "PS384": .ps384
            case "PS512": .ps512
            case "RS256": .rs256
            case "RS384": .rs384
            case "RS512": .rs512
            case "HS256": .hs256
            case "HS384": .hs384
            case "HS512": .hs512
            case "RSNULL": .rsnull
            case "ES256": .es256
            case "ES384": .es384
            case "ES512": .es512
            case "ES256K": .es256k
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ps256: "PS256"
        case .ps384: "PS384"
        case .ps512: "PS512"
        case .rs256: "RS256"
        case .rs384: "RS384"
        case .rs512: "RS512"
        case .hs256: "HS256"
        case .hs384: "HS384"
        case .hs512: "HS512"
        case .rsnull: "RSNULL"
        case .es256: "ES256"
        case .es384: "ES384"
        case .es512: "ES512"
        case .es256k: "ES256K"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Request.Sign {
    public enum Alg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ps256
        case ps384
        case ps512
        case rs256
        case rs384
        case rs512
        case hs256
        case hs384
        case hs512
        case rsnull
        case es256
        case es384
        case es512
        case es256k
        case other(String)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Request.UnwrapKey.Alg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RSA-OAEP": .rsaOaep
            case "RSA-OAEP-256": .rsaOaep256
            case "RSA1_5": .rsa15
            case "A128GCM": .a128gcm
            case "A192GCM": .a192gcm
            case "A256GCM": .a256gcm
            case "A128KW": .a128kw
            case "A192KW": .a192kw
            case "A256KW": .a256kw
            case "A128CBC": .a128cbc
            case "A192CBC": .a192cbc
            case "A256CBC": .a256cbc
            case "A128CBCPAD": .a128cbcpad
            case "A192CBCPAD": .a192cbcpad
            case "A256CBCPAD": .a256cbcpad
            case "CKM_AES_KEY_WRAP": .ckmAesKeyWrap
            case "CKM_AES_KEY_WRAP_PAD": .ckmAesKeyWrapPad
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rsaOaep: "RSA-OAEP"
        case .rsaOaep256: "RSA-OAEP-256"
        case .rsa15: "RSA1_5"
        case .a128gcm: "A128GCM"
        case .a192gcm: "A192GCM"
        case .a256gcm: "A256GCM"
        case .a128kw: "A128KW"
        case .a192kw: "A192KW"
        case .a256kw: "A256KW"
        case .a128cbc: "A128CBC"
        case .a192cbc: "A192CBC"
        case .a256cbc: "A256CBC"
        case .a128cbcpad: "A128CBCPAD"
        case .a192cbcpad: "A192CBCPAD"
        case .a256cbcpad: "A256CBCPAD"
        case .ckmAesKeyWrap: "CKM_AES_KEY_WRAP"
        case .ckmAesKeyWrapPad: "CKM_AES_KEY_WRAP_PAD"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Request.UnwrapKey {
    public enum Alg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rsaOaep
        case rsaOaep256
        case rsa15
        case a128gcm
        case a192gcm
        case a256gcm
        case a128kw
        case a192kw
        case a256kw
        case a128cbc
        case a192cbc
        case a256cbc
        case a128cbcpad
        case a192cbcpad
        case a256cbcpad
        case ckmAesKeyWrap
        case ckmAesKeyWrapPad
        case other(String)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Request.UnwrapKey: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "alg": alg as Any,
                "value": "hidden",
                "iv": iv as Any,
                "aad": aad as Any,
                "tag": tag as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Request.Verify.Alg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PS256": .ps256
            case "PS384": .ps384
            case "PS512": .ps512
            case "RS256": .rs256
            case "RS384": .rs384
            case "RS512": .rs512
            case "HS256": .hs256
            case "HS384": .hs384
            case "HS512": .hs512
            case "RSNULL": .rsnull
            case "ES256": .es256
            case "ES384": .es384
            case "ES512": .es512
            case "ES256K": .es256k
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ps256: "PS256"
        case .ps384: "PS384"
        case .ps512: "PS512"
        case .rs256: "RS256"
        case .rs384: "RS384"
        case .rs512: "RS512"
        case .hs256: "HS256"
        case .hs384: "HS384"
        case .hs512: "HS512"
        case .rsnull: "RSNULL"
        case .es256: "ES256"
        case .es384: "ES384"
        case .es512: "ES512"
        case .es256k: "ES256K"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Request.Verify {
    public enum Alg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ps256
        case ps384
        case ps512
        case rs256
        case rs384
        case rs512
        case hs256
        case hs384
        case hs512
        case rsnull
        case es256
        case es384
        case es512
        case es256k
        case other(String)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Request.WrapKey.Alg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RSA-OAEP": .rsaOaep
            case "RSA-OAEP-256": .rsaOaep256
            case "RSA1_5": .rsa15
            case "A128GCM": .a128gcm
            case "A192GCM": .a192gcm
            case "A256GCM": .a256gcm
            case "A128KW": .a128kw
            case "A192KW": .a192kw
            case "A256KW": .a256kw
            case "A128CBC": .a128cbc
            case "A192CBC": .a192cbc
            case "A256CBC": .a256cbc
            case "A128CBCPAD": .a128cbcpad
            case "A192CBCPAD": .a192cbcpad
            case "A256CBCPAD": .a256cbcpad
            case "CKM_AES_KEY_WRAP": .ckmAesKeyWrap
            case "CKM_AES_KEY_WRAP_PAD": .ckmAesKeyWrapPad
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rsaOaep: "RSA-OAEP"
        case .rsaOaep256: "RSA-OAEP-256"
        case .rsa15: "RSA1_5"
        case .a128gcm: "A128GCM"
        case .a192gcm: "A192GCM"
        case .a256gcm: "A256GCM"
        case .a128kw: "A128KW"
        case .a192kw: "A192KW"
        case .a256kw: "A256KW"
        case .a128cbc: "A128CBC"
        case .a192cbc: "A192CBC"
        case .a256cbc: "A256CBC"
        case .a128cbcpad: "A128CBCPAD"
        case .a192cbcpad: "A192CBCPAD"
        case .a256cbcpad: "A256CBCPAD"
        case .ckmAesKeyWrap: "CKM_AES_KEY_WRAP"
        case .ckmAesKeyWrapPad: "CKM_AES_KEY_WRAP_PAD"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Request.WrapKey {
    public enum Alg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rsaOaep
        case rsaOaep256
        case rsa15
        case a128gcm
        case a192gcm
        case a256gcm
        case a128kw
        case a192kw
        case a256kw
        case a128cbc
        case a192cbc
        case a256cbc
        case a128cbcpad
        case a192cbcpad
        case a256cbcpad
        case ckmAesKeyWrap
        case ckmAesKeyWrapPad
        case other(String)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Request.WrapKey: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "alg": alg as Any,
                "value": "hidden",
                "iv": iv as Any,
                "aad": aad as Any,
                "tag": tag as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Request.Create.Kty {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EC": .ec
            case "EC-HSM": .ecHsm
            case "RSA": .rsa
            case "RSA-HSM": .rsaHsm
            case "oct": .oct
            case "oct-HSM": .octHsm
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ec: "EC"
        case .ecHsm: "EC-HSM"
        case .rsa: "RSA"
        case .rsaHsm: "RSA-HSM"
        case .oct: "oct"
        case .octHsm: "oct-HSM"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Request.Create.KeyOps {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "encrypt": .encrypt
            case "decrypt": .decrypt
            case "sign": .sign
            case "verify": .verify
            case "wrapKey": .wrapKey
            case "unwrapKey": .unwrapKey
            case "import": .`import`
            case "export": .export
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .encrypt: "encrypt"
        case .decrypt: "decrypt"
        case .sign: "sign"
        case .verify: "verify"
        case .wrapKey: "wrapKey"
        case .unwrapKey: "unwrapKey"
        case .`import`: "import"
        case .export: "export"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Request.Create.Crv {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "P-256": .p256
            case "P-384": .p384
            case "P-521": .p521
            case "P-256K": .p256K
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .p256: "P-256"
        case .p384: "P-384"
        case .p521: "P-521"
        case .p256K: "P-256K"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Request.Create {
    public enum Kty: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ec
        case ecHsm
        case rsa
        case rsaHsm
        case oct
        case octHsm
        case other(String)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Request.Create {
    public enum KeyOps: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case encrypt
        case decrypt
        case sign
        case verify
        case wrapKey
        case unwrapKey
        case `import`
        case export
        case other(String)
    }
}

extension MicrosoftAzureKeyVaultContracts.API.Keys.Request.Create {
    public enum Crv: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case p256
        case p384
        case p521
        case p256K
        case other(String)
    }
}
