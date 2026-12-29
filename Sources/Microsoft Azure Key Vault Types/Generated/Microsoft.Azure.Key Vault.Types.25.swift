import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Microsoft.Azure.`Key Vault` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CertificateOperation: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var issuer: Microsoft.Azure.`Key Vault`.IssuerParameters?
        public var csr: IETF.RFC.`4648`.Base64.Bytes?
        public var cancellationRequested: Bool?
        public var status: String?
        public var statusDetails: String?
        public var error: Microsoft.Azure.`Key Vault`.ErrorDetail?
        public var target: String?
        @Named("preserveCertOrder")
        public var preserveCertOrder: Bool?
        public var requestId: String?

        public init(
            id: String? = nil,
            issuer: Microsoft.Azure.`Key Vault`.IssuerParameters? = nil,
            csr: IETF.RFC.`4648`.Base64.Bytes? = nil,
            cancellationRequested: Bool? = nil,
            status: String? = nil,
            statusDetails: String? = nil,
            error: Microsoft.Azure.`Key Vault`.ErrorDetail? = nil,
            target: String? = nil,
            preserveCertOrder: Bool? = nil,
            requestId: String? = nil
        ) {
            self.id = id
            self.issuer = issuer
            self.csr = csr
            self.cancellationRequested = cancellationRequested
            self.status = status
            self.statusDetails = statusDetails
            self.error = error
            self.target = target
            self.preserveCertOrder = preserveCertOrder
            self.requestId = requestId
        }
    }
}
