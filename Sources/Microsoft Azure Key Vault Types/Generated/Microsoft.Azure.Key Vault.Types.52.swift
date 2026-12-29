public import JSON
public import JSON_Macros

extension Microsoft.Azure.`Key Vault` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorDetail: Hashable, Sendable, JSON.Coded {
        public var code: String?
        public var message: String?
        public var innererror: Microsoft.Azure.`Key Vault`.Indirect<Microsoft.Azure.`Key Vault`.ErrorDetail>?

        public init(code: String? = nil, message: String? = nil, innererror: Microsoft.Azure.`Key Vault`.Indirect<Microsoft.Azure.`Key Vault`.ErrorDetail>? = nil) {
            self.code = code
            self.message = message
            self.innererror = innererror
        }
    }
}
