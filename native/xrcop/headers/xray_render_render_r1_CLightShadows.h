// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_r1 {
class CLightShadows {
public:
    CLightShadows();
    auto add_element(xray::render::render_r1::R_dsgraph::_MatrixItem const&);
    auto calculate();
    auto recreate_rt();
    auto render();
    auto set_object(IRenderable*);
    ~CLightShadows();
};
} // namespace render_r1
} // namespace render
} // namespace xray
