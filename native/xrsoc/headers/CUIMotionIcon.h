// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIMotionIcon {
public:
    auto AttachToMinimap(_rect<float> const&);
    CUIMotionIcon();
    auto Draw();
    auto Init();
    auto ResetVisibility();
    auto SetActorVisibility(unsigned short, float);
    auto SetLuminosity(float);
    auto SetNoise(float);
    auto SetPower(float);
    auto ShowState(CUIMotionIcon::EState);
    auto Update();
    auto create_states(CUIXml&);
    ~CUIMotionIcon();
};
