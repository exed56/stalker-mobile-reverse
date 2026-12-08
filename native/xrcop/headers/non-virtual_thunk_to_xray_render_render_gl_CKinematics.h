// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace non-virtual thunk to xray {
namespace render {
namespace render_gl {
class CKinematics {
public:
    auto Bone_Calculate(CBoneData*, Fmatrix*);
    auto Bone_GetAnimPos(Fmatrix&, unsigned short, unsigned char, bool);
    auto CalculateBones(int);
    auto CalculateBones_Invalidate();
    auto EnumBoneVertices(SEnumVerticesCallback&, unsigned short);
    auto LL_AddTransformToBone(KinematicsABT::additional_bone_transform&);
    auto LL_BoneID(char const*);
    auto LL_BoneID(shared_str const&);
    auto LL_BoneName_dbg(unsigned short);
    auto LL_ClearAdditionalTransform(unsigned short);
    auto LL_GetBindTransform(std::__ndk1::vector<Fmatrix, xalloc<Fmatrix> >&);
    auto LL_GetBoneGroups(std::__ndk1::vector<std::__ndk1::vector<unsigned short, xalloc<unsigned short> >, xalloc<std::__ndk1::vector<unsigned short, xalloc<unsigned short> > > >&);
    auto LL_SetBoneVisible(unsigned short, int, int);
    auto LL_SetBonesVisible(unsigned long);
    auto PickBone(Fmatrix const&, IKinematics::pick_result&, float, _vector3<float> const&, _vector3<float> const&, unsigned short);
};
} // namespace render_gl
} // namespace render
} // namespace non-virtual thunk to xray
