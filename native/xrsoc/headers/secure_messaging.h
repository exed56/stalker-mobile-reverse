// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class secure_messaging {
public:
    auto decrypt(void*, unsigned int, secure_messaging::key_t const&);
    auto encrypt(void*, unsigned int, secure_messaging::key_t const&);
    auto generate_key(int, secure_messaging::key_t&);
};
