// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace extrapolation {
class pose {
public:
    auto add(extrapolation::pose const&);
    auto get(Fmatrix&) const;
    auto identity();
    auto invert();
    auto mul(float);
    pose();
    auto set(Fmatrix const&);
};
} // namespace extrapolation
