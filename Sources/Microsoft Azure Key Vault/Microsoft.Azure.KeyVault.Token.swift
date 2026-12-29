extension Microsoft.Azure.KeyVault {
    public struct Token: Sendable, Equatable {
        package let text: String

        public init(_ text: String) throws(Microsoft.Azure.KeyVault.Token.Error) {
            guard !text.isEmpty else { throw .empty }
            self.text = text
        }
    }
}

extension Microsoft.Azure.KeyVault.Token: CustomStringConvertible, CustomDebugStringConvertible, CustomReflectable {
    public var description: String { "Microsoft.Azure.KeyVault.Token(redacted)" }

    public var debugDescription: String { description }

    public var customMirror: Mirror { Mirror(self, children: [], displayStyle: .struct) }
}

extension Microsoft.Azure.KeyVault.Token: Swift.Hashable {}
