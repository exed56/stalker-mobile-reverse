// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_r1 {
class R_hemi {
public:
    R_hemi(xray::render::render_r1::CBackend&);
    auto c_update(IRenderVisual*);
    auto set_material(float, float, float, float);
    auto set_neg_faces(float, float, float);
    auto set_pos_faces(float, float, float);
    auto unmap();
};
} // namespace render_r1
} // namespace render
} // namespace xray
