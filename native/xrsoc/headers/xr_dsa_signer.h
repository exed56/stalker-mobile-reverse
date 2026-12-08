// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class xr_dsa_signer {
public:
    auto sign(unsigned char const*, unsigned int);
    auto sign_mt(unsigned char const*, unsigned int, fastdelegate::FastDelegate<void (long)>);
    xr_dsa_signer(unsigned char const*, unsigned char const*, unsigned char const*);
    ~xr_dsa_signer();
};
