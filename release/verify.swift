// Whether an update's signature is by the key an app trusts, without its private half.
// usage: swift verify.swift <SUPublicEDKey> <edSignature> <file>
import CryptoKit
import Foundation

let arguments = CommandLine.arguments
guard arguments.count == 4,
      let key = Data(base64Encoded: arguments[1]).flatMap({ try? Curve25519.Signing.PublicKey(rawRepresentation: $0) }),
      let signature = Data(base64Encoded: arguments[2]),
      let file = try? Data(contentsOf: URL(fileURLWithPath: arguments[3]))
else { exit(2) }
exit(key.isValidSignature(signature, for: file) ? 0 : 1)
