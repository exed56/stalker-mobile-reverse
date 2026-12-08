// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_gl {
class CSkeletonX {
public:
    auto AfterLoad(xray::render::render_gl::CKinematics*, unsigned short);
    auto _Copy(xray::render::render_gl::CSkeletonX*);
    auto _FillVerticesSoft1W(Fmatrix const&, xray::render::render_gl::CSkeletonWallmark&, _vector3<float> const&, float, unsigned short*, std::__ndk1::vector<unsigned short, xalloc<unsigned short> >&);
    auto _FillVerticesSoft2W(Fmatrix const&, xray::render::render_gl::CSkeletonWallmark&, _vector3<float> const&, float, unsigned short*, std::__ndk1::vector<unsigned short, xalloc<unsigned short> >&);
    auto _FillVerticesSoft3W(Fmatrix const&, xray::render::render_gl::CSkeletonWallmark&, _vector3<float> const&, float, unsigned short*, std::__ndk1::vector<unsigned short, xalloc<unsigned short> >&);
    auto _FillVerticesSoft4W(Fmatrix const&, xray::render::render_gl::CSkeletonWallmark&, _vector3<float> const&, float, unsigned short*, std::__ndk1::vector<unsigned short, xalloc<unsigned short> >&);
    auto _Load(char const*, IReader*, unsigned int&);
    auto _PickBoneSoft1W(IKinematics::pick_result&, float, _vector3<float> const&, _vector3<float> const&, unsigned short*, std::__ndk1::vector<unsigned short, xalloc<unsigned short> >&);
    auto _PickBoneSoft2W(IKinematics::pick_result&, float, _vector3<float> const&, _vector3<float> const&, unsigned short*, std::__ndk1::vector<unsigned short, xalloc<unsigned short> >&);
    auto _PickBoneSoft3W(IKinematics::pick_result&, float, _vector3<float> const&, _vector3<float> const&, unsigned short*, std::__ndk1::vector<unsigned short, xalloc<unsigned short> >&);
    auto _PickBoneSoft4W(IKinematics::pick_result&, float, _vector3<float> const&, _vector3<float> const&, unsigned short*, std::__ndk1::vector<unsigned short, xalloc<unsigned short> >&);
    auto _Render(xray::render::render_gl::CBackend&, resptr_core<xray::render::render_gl::SGeometry, xray::render::render_gl::resptrcode_geom>&, unsigned int, unsigned int, unsigned int);
    auto _Render_soft(xray::render::render_gl::CBackend&, resptr_core<xray::render::render_gl::SGeometry, xray::render::render_gl::resptrcode_geom>&, unsigned int, unsigned int, unsigned int);
    auto has_visible_bones();
};
} // namespace render_gl
} // namespace render
} // namespace xray
