// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class non-virtual thunk to CWeaponRPG7 {
public:
    auto FireStart();
    auto Load(char const*);
    auto OnEvent(NET_Packet&, unsigned short);
    auto OnStateSwitch(unsigned int, unsigned int);
    auto SwitchState(unsigned int);
    auto net_Import(NET_Packet&);
    auto net_Spawn(CSE_Abstract*);
    auto on_a_hud_attach();
    ~CWeaponRPG7();
};
