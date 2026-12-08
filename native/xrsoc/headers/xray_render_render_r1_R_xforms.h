// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_r1 {
class R_xforms {
public:
    R_xforms(xray::render::render_r1::CBackend&);
    auto apply_invw();
    auto set_P(Fmatrix const&);
    auto set_V(Fmatrix const&);
    auto set_W(Fmatrix const&);
    auto unmap();
};
} // namespace render_r1
} // namespace render
} // namespace xray
