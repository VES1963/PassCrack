import PassCrackFFI
import Foundation

public enum PassCrackError: LocalizedError {
    case Err(String)

    public var errorDescription: String? {
        switch self {
        case .Err(let message):
            return message
        }
    }
}

public struct PassCrack {
    // uint64_t ext_add(uint64_t lhs, uint64_t rhs);
    // const char* ext_hello_world(const char* s); // Must be freed
    // const char* ext_test_passwords(const char* s); // Must be freed
    // void free_strings(const char* s) // Frees the strings
    public static func add(_ lhs: UInt64, _ rhs: UInt64) -> UInt64 {
        return ext_add(lhs, rhs)
    }

    public static func hello_world(_ input: String) throws {
        if let errorPtr = ext_hello_world(input) {
            defer { free_strings(errorPtr) }
            let message = String(cString: errorPtr)
            throw PassCrackError.Err(message)
        }
    }

    public static func test_passwords(_ input: String) throws {
        if let errorPtr = ext_test_passwords(input) {
            defer { free_strings(errorPtr) }
            let message = String(cString: errorPtr)
            throw PassCrackError.Err(message)
        }
    }
}