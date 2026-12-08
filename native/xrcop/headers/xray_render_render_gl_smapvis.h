// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_gl {
class smapvis {
public:
    auto begin();
    auto end();
    auto flushoccq();
    auto invalidate();
    auto mark();
    auto resetoccq();
    auto rfeedback_static(xray::render::render_gl::dxRender_Visual*);
    smapvis();
    ~smapvis();
};
} // namespace render_gl
} // namespace render
} // namespace xray
