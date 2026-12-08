// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class NET_Compressor {
public:
    auto Compress(unsigned char*, unsigned int const&, unsigned char*, unsigned int const&);
    auto Decompress(unsigned char*, unsigned int const&, unsigned char*, unsigned int const&);
    auto DumpStats(bool) const;
    NET_Compressor();
    auto compressed_size(unsigned int const&) const;
    ~NET_Compressor();
};
