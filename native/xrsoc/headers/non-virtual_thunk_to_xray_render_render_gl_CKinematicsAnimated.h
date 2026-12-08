// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace non-virtual thunk to xray {
namespace render {
namespace render_gl {
class CKinematicsAnimated {
public:
    auto GetBlendDestroyCallback();
    auto ID_Cycle(char const*);
    auto ID_Cycle(shared_str);
    auto ID_Cycle_Safe(char const*);
    auto ID_Cycle_Safe(shared_str);
    auto ID_FX(char const*);
    auto ID_FX_Safe(char const*);
    auto LL_AddTransformToBone(KinematicsABT::additional_bone_transform&);
    auto LL_BoneMatrixBuild(CBoneInstance&, Fmatrix const*, SKeyTable const&);
    auto LL_BuldBoneMatrixDequatize(CBoneData const*, unsigned char, SKeyTable&);
    auto LL_ClearAdditionalTransform(unsigned short);
    auto LL_CloseCycle(unsigned short, unsigned char);
    auto LL_IterateBlends(IterateBlendsCallback&);
    auto LL_MotionID(char const*);
    auto LL_PartBlend(unsigned int, unsigned int);
    auto LL_PartBlendsCount(unsigned int);
    auto LL_PartID(char const*);
    auto LL_PlayCycle(unsigned short, MotionID, int, float, float, float, int, void (*)(CBlend*), void*, unsigned char);
    auto LL_PlayCycle(unsigned short, MotionID, int, void (*)(CBlend*), void*, unsigned char);
    auto LL_SetChannelFactor(unsigned short, float);
    auto LL_UpdateTracks(float, bool, bool);
    auto OnCalculateBones();
    auto PlayCycle(MotionID, int, void (*)(CBlend*), void*, unsigned char);
    auto PlayCycle(char const*, int, void (*)(CBlend*), void*, unsigned char);
    auto PlayCycle(unsigned short, MotionID, int, void (*)(CBlend*), void*, unsigned char);
    auto PlayFX(MotionID, float);
    auto PlayFX(char const*, float);
    auto PlayFX_Safe(char const*, float);
    auto SetBlendDestroyCallback(IBlendDestroyCallback*);
    auto SetUpdateTracksCalback(IUpdateTracksCallback*);
    auto UpdateTracks();
    auto get_animation_length(MotionID);
    ~CKinematicsAnimated();
};
} // namespace render_gl
} // namespace render
} // namespace non-virtual thunk to xray
