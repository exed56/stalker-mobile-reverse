// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_r1 {
class CSkeletonX_ext {
public:
    auto _CollectBoneFaces(xray::render::render_r1::Fvisual*, unsigned int, unsigned int);
    auto _EnumBoneVertices(SEnumVerticesCallback&, xray::render::render_r1::Fvisual*, unsigned short, unsigned int, unsigned int) const;
    auto _FillVertices(Fmatrix const&, xray::render::render_r1::CSkeletonWallmark&, _vector3<float> const&, float, xray::render::render_r1::Fvisual*, unsigned short, unsigned int, unsigned int);
    auto _Load_hw(xray::render::render_r1::Fvisual&, void*);
    auto _PickBone(IKinematics::pick_result&, float, _vector3<float> const&, _vector3<float> const&, xray::render::render_r1::Fvisual*, unsigned short, unsigned int, unsigned int);
};
} // namespace render_r1
} // namespace render
} // namespace xray
