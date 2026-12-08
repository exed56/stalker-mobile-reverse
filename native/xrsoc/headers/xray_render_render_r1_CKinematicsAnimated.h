// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_r1 {
class CKinematicsAnimated {
public:
    auto Bone_Motion_Start(CBoneData*, CBlend*);
    auto Bone_Motion_Start_IM(CBoneData*, CBlend*);
    auto Bone_Motion_Stop(CBoneData*, CBlend*);
    auto Bone_Motion_Stop_IM(CBoneData*, CBlend*);
    auto BuildBoneMatrix(CBoneData const*, CBoneInstance&, Fmatrix const*, unsigned char);
    auto ChannelFactorsStartup();
    auto Copy(xray::render::render_r1::dxRender_Visual*);
    auto DestroyCycle(CBlend&);
    auto GetBlendDestroyCallback();
    auto IBlendSetup(CBlend&, unsigned short, unsigned char, MotionID, int, float, float, float, int, void (*)(CBlend*), void*);
    auto IBlend_Create();
    auto IBlend_Startup();
    auto IBoneInstances_Create();
    auto IBoneInstances_Destroy();
    auto ID_Cycle(char const*);
    auto ID_Cycle(shared_str);
    auto ID_Cycle_Safe(char const*);
    auto ID_Cycle_Safe(shared_str);
    auto ID_FX(char const*);
    auto ID_FX_Safe(char const*);
    auto IFXBlendSetup(CBlend&, MotionID, float, float, float, float, unsigned short);
    auto LL_AddTransformToBone(KinematicsABT::additional_bone_transform&);
    auto LL_BoneMatrixBuild(CBoneInstance&, Fmatrix const*, SKeyTable const&);
    auto LL_BuldBoneMatrixDequatize(CBoneData const*, unsigned char, SKeyTable&);
    auto LL_ClearAdditionalTransform(unsigned short);
    auto LL_CloseCycle(unsigned short, unsigned char);
    auto LL_FadeCycle(unsigned short, float, unsigned char);
    auto LL_IterateBlends(IterateBlendsCallback&);
    auto LL_MotionID(char const*);
    auto LL_PartBlend(unsigned int, unsigned int);
    auto LL_PartBlendsCount(unsigned int);
    auto LL_PartID(char const*);
    auto LL_PlayCycle(unsigned short, MotionID, int, float, float, float, int, void (*)(CBlend*), void*, unsigned char);
    auto LL_PlayCycle(unsigned short, MotionID, int, void (*)(CBlend*), void*, unsigned char);
    auto LL_PlayFX(unsigned short, MotionID, float, float, float, float);
    auto LL_SetChannelFactor(unsigned short, float);
    auto LL_UpdateFxTracks(float);
    auto LL_UpdateTracks(float, bool, bool);
    auto Load(char const*, IReader*, unsigned int);
    auto OnCalculateBones();
    auto PlayCycle(MotionID, int, void (*)(CBlend*), void*, unsigned char);
    auto PlayCycle(char const*, int, void (*)(CBlend*), void*, unsigned char);
    auto PlayCycle(unsigned short, MotionID, int, void (*)(CBlend*), void*, unsigned char);
    auto PlayFX(MotionID, float);
    auto PlayFX(char const*, float);
    auto PlayFX_Safe(char const*, float);
    auto Release();
    auto SetBlendDestroyCallback(IBlendDestroyCallback*);
    auto SetUpdateTracksCalback(IUpdateTracksCallback*);
    auto Spawn();
    auto UpdateTracks();
    auto get_animation_length(MotionID);
    ~CKinematicsAnimated();
};
} // namespace render_r1
} // namespace render
} // namespace xray
