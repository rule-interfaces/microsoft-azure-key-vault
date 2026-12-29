import Coder_Macros
public import JSON
public import JSON_Macros

extension Microsoft.Azure.`Key Vault` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubjectAlternativeNames: Hashable, Sendable, JSON.Coded {
        public var emails: [String]?
        public var dnsNames: [String]?
        public var upns: [String]?
        public var uris: [String]?
        @Named("ipAddresses")
        public var ipAddresses: [String]?

        public init(emails: [String]? = nil, dnsNames: [String]? = nil, upns: [String]? = nil, uris: [String]? = nil, ipAddresses: [String]? = nil) {
            self.emails = emails
            self.dnsNames = dnsNames
            self.upns = upns
            self.uris = uris
            self.ipAddresses = ipAddresses
        }
    }
}
