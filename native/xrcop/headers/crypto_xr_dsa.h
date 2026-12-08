// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace crypto {
class xr_dsa {
public:
    auto sign(crypto::xr_dsa::private_key_t const&, unsigned char const*, unsigned int) const;
    auto verify(crypto::xr_dsa::public_key_t const&, unsigned char const*, unsigned int, shared_str const&) const;
    xr_dsa(unsigned char const*, unsigned char const*, unsigned char const*);
    ~xr_dsa();
};
} // namespace crypto
