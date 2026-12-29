import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Microsoft.Azure.`Key Vault` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeyAttestation: Hashable, Sendable, JSON.Coded {
        @Named("certificatePemFile")
        public var certificatePemFile: IETF.RFC.`4648`.Base64.URL.Unpadded?
        @Named("privateKeyAttestation")
        public var privateKeyAttestation: IETF.RFC.`4648`.Base64.URL.Unpadded?
        @Named("publicKeyAttestation")
        public var publicKeyAttestation: IETF.RFC.`4648`.Base64.URL.Unpadded?
        public var version: String?

        public init(
            certificatePemFile: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil,
            privateKeyAttestation: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil,
            publicKeyAttestation: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil,
            version: String? = nil
        ) {
            self.certificatePemFile = certificatePemFile
            self.privateKeyAttestation = privateKeyAttestation
            self.publicKeyAttestation = publicKeyAttestation
            self.version = version
        }
    }
}
