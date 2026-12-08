// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class IWriter {
public:
    auto VPrintf(char const*, std::__va_list);
    auto chunk_size();
    auto close_chunk();
    auto open_chunk(unsigned int);
    auto w_chunk(unsigned int, void*, unsigned long);
    auto w_compressed(void*, unsigned long);
    auto w_printf(char const*, ...);
    auto w_sdir(_vector3<float> const&);
};
