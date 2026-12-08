// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class non-virtual thunk to CWeaponMagazinedWGrenade {
public:
    auto Action(unsigned short, unsigned int);
    auto FireEnd();
    auto GetCurrentHudOffsetIdx();
    auto Load(char const*);
    auto OnAnimationEnd(unsigned int);
    auto OnEvent(NET_Packet&, unsigned short);
    auto OnH_B_Independent(bool);
    auto OnStateSwitch(unsigned int, unsigned int);
    auto PlayAnimBore();
    auto PlayAnimIdle();
    auto load(IReader&);
    auto net_Destroy();
    auto net_Export(NET_Packet&);
    auto net_Import(NET_Packet&);
    auto net_Spawn(CSE_Abstract*);
    auto save(NET_Packet&);
    ~CWeaponMagazinedWGrenade();
};
