// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_gl {
class CPortalTraverser {
public:
    CPortalTraverser();
    auto fade_portal(xray::render::render_gl::CPortal*, float);
    auto fade_render();
    auto traverse(IRender_Sector*, CFrustum&, _vector3<float>&, Fmatrix&, unsigned int);
    auto traverse_all(std::__ndk1::vector<xray::render::render_gl::CSector*, xalloc<xray::render::render_gl::CSector*> > const&, CFrustum&, _vector3<float>&, Fmatrix&, unsigned int);
    auto traverse_sector(xray::render::render_gl::CSector*, CFrustum&, xray::render::render_gl::_scissor&);
};
} // namespace render_gl
} // namespace render
} // namespace xray
