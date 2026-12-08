// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class non-virtual thunk to CWeaponMagazined {
public:
    auto Action(unsigned short, unsigned int);
    auto FireEnd();
    auto FireStart();
    auto Load(char const*);
    auto OnAnimationEnd(unsigned int);
    auto OnH_A_Chield();
    auto OnMotionMark(unsigned int, motion_marks const&);
    auto OnStateSwitch(unsigned int, unsigned int);
    auto PlayAnimIdle();
    auto PlayAnimIdleMoving();
    auto PlayAnimIdleMovingCrouch();
    auto PlayAnimIdleSprint();
    auto UpdateCL();
    auto load(IReader&);
    auto net_Destroy();
    auto net_Export(NET_Packet&);
    auto net_Import(NET_Packet&);
    auto save(NET_Packet&);
    ~CWeaponMagazined();
};
