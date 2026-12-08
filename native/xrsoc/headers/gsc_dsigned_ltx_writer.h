// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class gsc_dsigned_ltx_writer {
public:
    gsc_dsigned_ltx_writer(unsigned char const*, unsigned char const*, unsigned char const*, void (*)(crypto::xr_dsa::private_key_t&));
    auto sign_and_save(IWriter&);
    ~gsc_dsigned_ltx_writer();
};
