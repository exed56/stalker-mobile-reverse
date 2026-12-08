// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class compression {
public:
    auto deinit_lzo(unsigned char*&, compression::lzo_dictionary_buffer&);
    auto deinit_ppmd_trained_stream(compression::ppmd::stream*&);
    auto init_lzo(unsigned char*&, unsigned char*&, compression::lzo_dictionary_buffer&);
    auto init_ppmd_trained_stream(compression::ppmd::stream*&);
};
