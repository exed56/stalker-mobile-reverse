// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_gl {
class gamma_visual_material {
public:
    auto available();
    auto copy_material(xray::render::render_gl::dxRender_Visual&, xray::render::render_gl::dxRender_Visual const&);
    auto forget_visual(xray::render::render_gl::dxRender_Visual const&);
    auto parts(IRenderVisual const*);
    auto remember_material(xray::render::render_gl::dxRender_Visual&, char const*, char const*, int);
    auto remember_parts(xray::render::render_gl::dxRender_Visual const&, xray::render::render_gl::dxRender_Visual const&, std::__ndk1::vector<xray::render::render_gl::dxRender_Visual*, xalloc<xray::render::render_gl::dxRender_Visual*> > const&, std::__ndk1::vector<xray::render::render_gl::dxRender_Visual*, xalloc<xray::render::render_gl::dxRender_Visual*> > const&);
    auto reset_texture(IRenderVisual const*, int);
    auto restore_parts(xray::render::render_gl::dxRender_Visual const&);
    auto set_texture(IRenderVisual const*, int, char const*);
};
} // namespace render_gl
} // namespace render
} // namespace xray
