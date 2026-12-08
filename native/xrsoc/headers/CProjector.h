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
    auto ns_get_cur_pitch() const;
    auto ns_get_cur_yaw() const;
    auto ns_get_tgt_pitch() const;
    auto ns_get_tgt_yaw() const;
    auto ns_set_cur_pitch(float);
    auto ns_set_cur_yaw(float);
    auto ns_set_tgt_pitch(float);
    auto ns_set_tgt_yaw(float);
    auto shedule_Update(unsigned int);
    ~CProjector();
};
