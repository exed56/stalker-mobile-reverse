// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_gl {
class CWallmarksEngine {
public:
    auto AddSkeletonWallmark(Fmatrix const*, xray::render::render_gl::CKinematics*, resptr_core<xray::render::render_gl::Shader, xray::render::render_gl::resptrcode_shader>&, _vector3<float> const&, _vector3<float> const&, float);
    auto AddSkeletonWallmark(intrusive_ptr<xray::render::render_gl::CSkeletonWallmark, intrusive_base>);
    auto AddStaticWallmark(CDB::TRI*, _vector3<float> const*, _vector3<float> const&, resptr_core<xray::render::render_gl::Shader, xray::render::render_gl::resptrcode_shader> const&, float);
    auto AddWallmark_internal(CDB::TRI*, _vector3<float> const*, _vector3<float> const&, resptr_core<xray::render::render_gl::Shader, xray::render::render_gl::resptrcode_shader> const&, float);
    auto AppendSlot(resptr_core<xray::render::render_gl::Shader, xray::render::render_gl::resptrcode_shader> const&);
    auto BuildMatrix(Fmatrix&, float, _vector3<float> const&);
    CWallmarksEngine();
    auto FindSlot(resptr_core<xray::render::render_gl::Shader, xray::render::render_gl::resptrcode_shader> const&);
    auto RecurseTri(unsigned int, Fmatrix&, xray::render::render_gl::CWallmarksEngine::static_wallmark&);
    auto Render();
    auto clear();
    auto static_wm_allocate();
    auto static_wm_destroy(xray::render::render_gl::CWallmarksEngine::static_wallmark*);
    auto static_wm_render(xray::render::render_gl::CWallmarksEngine::static_wallmark*, xray::render::render_gl::FVF::LIT*&);
    ~CWallmarksEngine();
};
} // namespace render_gl
} // namespace render
} // namespace xray
