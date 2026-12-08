// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CProjector {
public:
    auto BoneCallbackX(CBoneInstance*);
    auto BoneCallbackY(CBoneInstance*);
    CProjector();
    auto GetCurrentDirection();
    auto Load(char const*);
    auto SetTarget(_vector3<float> const&);
    auto TurnOff();
    auto TurnOn();
    auto UpdateCL();
    auto UsedAI_Locations();
    auto bfAssignObject(CScriptEntityAction*);
    auto bfAssignWatch(CScriptEntityAction*);
    auto net_Spawn(CSE_Abstract*);
    auto shedule_Update(unsigned int);
    ~CProjector();
};
