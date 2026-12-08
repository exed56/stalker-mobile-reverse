// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CFlashlight {
public:
    CFlashlight();
    auto Load(char const*);
    auto OnH_B_Independent(bool);
    auto OnMoveToRuck(SInvItemPlace const&);
    auto OnStateSwitch(unsigned int, unsigned int);
    auto ResetLanim();
    auto SetLanim(char const*, bool, int, float, float);
    auto SetLightActive(bool);
    auto UpdateCL();
    auto can_use_dynamic_lights();
    auto net_Spawn(CSE_Abstract*);
    ~CFlashlight();
};
