import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Microsoft_Azure_Key_Vault
import Microsoft_Azure_Key_Vault_Test_Support
import Testing

@Suite
struct `Microsoft.Azure.Key Vault.API.Laws Tests` {}

extension `Microsoft.Azure.Key Vault.API.Laws Tests` {
    static let secret = "s3cr3t-value"

    static func shown(_ value: some Any) -> String {
        var dumped = ""
        dump(value, to: &dumped)
        return "\(value) \(String(reflecting: value)) \(dumped)"
    }

    @Test
    func `a call to set a secret is read back from what it prints`() throws {
        let set = MicrosoftAzureKeyVaultContracts.API.Secrets.Request.Set(value: Self.secret)

        #expect(try Microsoft.Azure.KeyVault.API.Laws.reads(.secrets(.set(secretName: "db", set))))
        #expect(try Microsoft.Azure.KeyVault.API.Laws.reads(.keys(.rotate(keyName: "signing"))))
    }

    @Test
    func `the value of a secret does not show where a request or a reply is printed`() throws {
        let set = MicrosoftAzureKeyVaultContracts.API.Secrets.Request.Set(value: Self.secret)
        let bundle = Microsoft.Azure.KeyVault.SecretBundle(value: Self.secret)
        let key = Microsoft.Azure.KeyVault.JsonWebKey(d: .init(bytes: "s3cr3t".utf8.map { Byte($0) }))
        let credentials = Microsoft.Azure.KeyVault.IssuerCredentials(accountId: "a", pwd: Self.secret)

        #expect(!Self.shown(set).contains(Self.secret))
        #expect(!Self.shown(bundle).contains(Self.secret))
        #expect(!Self.shown(MicrosoftAzureKeyVaultContracts.API.Call.secrets(.set(secretName: "db", set))).contains(Self.secret))
        #expect(Self.shown(key).contains("hidden"))
        #expect(!Self.shown(credentials).contains(Self.secret))
    }

    @Test
    func `the token does not show where it is printed`() throws {
        let token = try Microsoft.Azure.KeyVault.Token(Self.secret)

        #expect(!Self.shown(token).contains(Self.secret))
    }

    @Test
    func `a refusal gives the vault's code and message and nothing of the reply beside them`() throws {
        var response = HTTP.Router.Response(
            status: .notFound,
            content: #"{"error":{"code":"SecretNotFound","message":"No such secret."},"value":"s3cr3t-value"}"#.utf8.map { Byte($0) }
        )
        let failure = try Microsoft.Azure.KeyVault.Failure.Refusal().parse(&response)

        #expect(failure == .refused(.init(code: "SecretNotFound", message: "No such secret."), .notFound))
        #expect(!Self.shown(failure).contains(Self.secret))
    }
}
