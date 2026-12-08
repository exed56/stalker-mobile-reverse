// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_r1 {
class R_tree {
public:
    R_tree(xray::render::render_r1::CBackend&);
    auto set_c_bias(float, float, float, float);
    auto set_c_scale(float, float, float, float);
    auto set_c_sun(float, float, float, float);
    auto set_consts(float, float, float, float);
    auto set_m_xform(Fmatrix&);
    auto set_m_xform_v(Fmatrix&);
    auto set_wave(_vector4<float>&);
    auto set_wind(_vector4<float>&);
    auto unmap();
};
} // namespace render_r1
} // namespace render
} // namespace xray
