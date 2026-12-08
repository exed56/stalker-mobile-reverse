// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class SPPInfo {
public:
    SPPInfo();
    auto add(SPPInfo const&);
    auto lerp(SPPInfo const&, SPPInfo const&, float);
    auto normalize();
    auto sub(SPPInfo const&);
    auto validate(char const*);
};
