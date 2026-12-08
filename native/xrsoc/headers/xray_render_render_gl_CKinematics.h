// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_gl {
class CKinematics {
public:
    auto AddWallmark(Fmatrix const*, _vector3<float> const&, _vector3<float> const&, resptr_core<xray::render::render_gl::Shader, xray::render::render_gl::resptrcode_shader>, float);
    auto BoneChain_Calculate(CBoneData const*, CBoneInstance&, unsigned char, bool);
    auto Bone_Calculate(CBoneData*, Fmatrix*);
    auto Bone_GetAnimPos(Fmatrix&, unsigned short, unsigned char, bool);
    auto BuildBoneMatrix(CBoneData const*, CBoneInstance&, Fmatrix const*, unsigned char);
    CKinematics();
    auto CLBone(CBoneData const*, CBoneInstance&, Fmatrix const*, unsigned char);
    auto CalculateBones(int);
    auto CalculateBonesAdditionalTransforms(CBoneData const*, CBoneInstance&, Fmatrix const*, unsigned char);
    auto CalculateBones_Invalidate();
    auto CalculateWallmarks(bool);
    auto ClearWallmarks();
    auto Copy(xray::render::render_gl::dxRender_Visual*);
    auto Depart();
    auto EnumBoneVertices(SEnumVerticesCallback&, unsigned short);
    auto IBoneInstances_Create();
    auto IBoneInstances_Destroy();
    auto LL_AddTransformToBone(KinematicsABT::additional_bone_transform&);
    auto LL_BoneID(char const*);
    auto LL_BoneID(shared_str const&);
    auto LL_BoneName_dbg(unsigned short);
    auto LL_ClearAdditionalTransform(unsigned short);
    auto LL_GetBindTransform(std::__ndk1::vector<Fmatrix, xalloc<Fmatrix> >&);
    auto LL_GetBoneGroups(std::__ndk1::vector<std::__ndk1::vector<unsigned short, xalloc<unsigned short> >, xalloc<std::__ndk1::vector<unsigned short, xalloc<unsigned short> > > >&);
    auto LL_GetChild(unsigned int);
    auto LL_SetBoneVisible(unsigned short, int, int);
    auto LL_SetBonesVisible(unsigned long);
    auto LL_Validate();
    auto Load(char const*, IReader*, unsigned int);
    auto PickBone(Fmatrix const&, IKinematics::pick_result&, float, _vector3<float> const&, _vector3<float> const&, unsigned short);
    auto Release();
    auto RenderWallmark(intrusive_ptr<xray::render::render_gl::CSkeletonWallmark, intrusive_base>, xray::render::render_gl::FVF::LIT*&);
    auto Spawn();
    auto Visibility_Update();
    ~CKinematics();
};
} // namespace render_gl
} // namespace render
} // namespace xray
