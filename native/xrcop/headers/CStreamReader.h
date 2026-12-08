// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CStreamReader {
public:
    auto advance(int const&);
    auto construct(int, unsigned long const&, unsigned long const&, unsigned long const&, unsigned long const&);
    auto destroy();
    auto find_chunk(unsigned int, bool*);
    auto map(unsigned long const&);
    auto open_chunk(unsigned long const&);
    auto r(void*, unsigned long);
    auto r_stringZ(shared_str&);
};
