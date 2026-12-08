// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_gl {
class CSkeletonX_PM {
public:
    auto AfterLoad(xray::render::render_gl::CKinematics*, unsigned short);
    auto Copy(xray::render::render_gl::dxRender_Visual*);
    auto EnumBoneVertices(SEnumVerticesCallback&, unsigned short);
    auto FillVertices(Fmatrix const&, xray::render::render_gl::CSkeletonWallmark&, _vector3<float> const&, float, unsigned short);
    auto Load(char const*, IReader*, unsigned int);
    auto PickBone(IKinematics::pick_result&, float, _vector3<float> const&, _vector3<float> const&, unsigned short);
    auto Release();
    auto Render(xray::render::render_gl::CBackend&, float, bool);
};
} // namespace render_gl
} // namespace render
} // namespace xray
