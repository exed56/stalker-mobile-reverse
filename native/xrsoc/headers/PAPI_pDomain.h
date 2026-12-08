// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace PAPI {
class pDomain {
public:
    auto Generate(PAPI::pVector&) const;
    auto Within(PAPI::pVector const&) const;
    pDomain(PAPI::PDomainEnum, float, float, float, float, float, float, float, float, float);
    auto transform(PAPI::pDomain const&, Fmatrix const&);
    auto transform_dir(PAPI::pDomain const&, Fmatrix const&);
};
} // namespace PAPI
