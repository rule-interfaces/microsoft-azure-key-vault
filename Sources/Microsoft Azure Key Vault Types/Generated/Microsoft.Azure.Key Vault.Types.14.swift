public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Microsoft.Azure.`Key Vault` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JsonWebKey: Hashable, Sendable, JSON.Coded {
        public var kid: String?
        public var kty: Microsoft.Azure.`Key Vault`.JsonWebKey.Kty?
        public var keyOps: [String]?
        public var n: IETF.RFC.`4648`.Base64.URL.Unpadded?
        public var e: IETF.RFC.`4648`.Base64.URL.Unpadded?
        public var d: IETF.RFC.`4648`.Base64.URL.Unpadded?
        public var dp: IETF.RFC.`4648`.Base64.URL.Unpadded?
        public var dq: IETF.RFC.`4648`.Base64.URL.Unpadded?
        public var qi: IETF.RFC.`4648`.Base64.URL.Unpadded?
        public var p: IETF.RFC.`4648`.Base64.URL.Unpadded?
        public var q: IETF.RFC.`4648`.Base64.URL.Unpadded?
        public var k: IETF.RFC.`4648`.Base64.URL.Unpadded?
        public var keyHsm: IETF.RFC.`4648`.Base64.URL.Unpadded?
        public var crv: Microsoft.Azure.`Key Vault`.JsonWebKey.Crv?
        public var x: IETF.RFC.`4648`.Base64.URL.Unpadded?
        public var y: IETF.RFC.`4648`.Base64.URL.Unpadded?

        public init(
            kid: String? = nil,
            kty: Microsoft.Azure.`Key Vault`.JsonWebKey.Kty? = nil,
            keyOps: [String]? = nil,
            n: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil,
            e: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil,
            d: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil,
            dp: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil,
            dq: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil,
            qi: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil,
            p: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil,
            q: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil,
            k: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil,
            keyHsm: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil,
            crv: Microsoft.Azure.`Key Vault`.JsonWebKey.Crv? = nil,
            x: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil,
            y: IETF.RFC.`4648`.Base64.URL.Unpadded? = nil
        ) {
            self.kid = kid
            self.kty = kty
            self.keyOps = keyOps
            self.n = n
            self.e = e
            self.d = d
            self.dp = dp
            self.dq = dq
            self.qi = qi
            self.p = p
            self.q = q
            self.k = k
            self.keyHsm = keyHsm
            self.crv = crv
            self.x = x
            self.y = y
        }
    }
}

extension Microsoft.Azure.`Key Vault`.JsonWebKey.Kty {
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

extension Microsoft.Azure.`Key Vault`.JsonWebKey.Crv {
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

extension Microsoft.Azure.`Key Vault`.JsonWebKey {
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

extension Microsoft.Azure.`Key Vault`.JsonWebKey {
    public enum Crv: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case p256
        case p384
        case p521
        case p256K
        case other(String)
    }
}

extension Microsoft.Azure.`Key Vault`.JsonWebKey: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "kid": kid as Any,
                "kty": kty as Any,
                "keyOps": keyOps as Any,
                "n": n as Any,
                "e": e as Any,
                "d": d.map { _ in "hidden" } as Any,
                "dp": dp.map { _ in "hidden" } as Any,
                "dq": dq.map { _ in "hidden" } as Any,
                "qi": qi.map { _ in "hidden" } as Any,
                "p": p.map { _ in "hidden" } as Any,
                "q": q.map { _ in "hidden" } as Any,
                "k": k.map { _ in "hidden" } as Any,
                "keyHsm": keyHsm.map { _ in "hidden" } as Any,
                "crv": crv as Any,
                "x": x as Any,
                "y": y as Any,
            ],
            displayStyle: .struct
        )
    }
}
