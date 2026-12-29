public import JSON
public import JSON_Macros

extension Microsoft.Azure.KeyVault {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LifetimeActionsType: Hashable, Sendable, JSON.Coded {
        public var type: Microsoft.Azure.KeyVault.LifetimeActionsType.TypeValue?

        public init(type: Microsoft.Azure.KeyVault.LifetimeActionsType.TypeValue? = nil) {
            self.type = type
        }
    }
}

extension Microsoft.Azure.KeyVault.LifetimeActionsType.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Rotate": .rotate
            case "Notify": .notify
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rotate: "Rotate"
        case .notify: "Notify"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.KeyVault.LifetimeActionsType {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rotate
        case notify
        case other(String)
    }
}
