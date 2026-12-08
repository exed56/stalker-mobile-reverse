// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_r1 {
class CPortalTraverser {
public:
    CPortalTraverser();
    auto fade_portal(xray::render::render_r1::CPortal*, float);
    auto fade_render();
    auto traverse(IRender_Sector*, CFrustum&, _vector3<float>&, Fmatrix&, unsigned int);
    auto traverse_all(std::__ndk1::vector<xray::render::render_r1::CSector*, xalloc<xray::render::render_r1::CSector*> > const&, CFrustum&, _vector3<float>&, Fmatrix&, unsigned int);
    auto traverse_sector(xray::render::render_r1::CSector*, CFrustum&, xray::render::render_r1::_scissor&);
};
} // namespace render_r1
} // namespace render
} // namespace xray
