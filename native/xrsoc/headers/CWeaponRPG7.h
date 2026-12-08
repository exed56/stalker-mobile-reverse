// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CWeaponRPG7 {
public:
    auto AllowBore();
    CWeaponRPG7();
    auto FireStart();
    auto FireTrace(_vector3<float> const&, _vector3<float> const&);
    auto Load(char const*);
    auto OnEvent(NET_Packet&, unsigned short);
    auto OnStateSwitch(unsigned int, unsigned int);
    auto PlayAnimReload();
    auto ReloadMagazine();
    auto SwitchState(unsigned int);
    auto UnloadMagazine(bool);
    auto UpdateMissileVisibility();
    auto net_Import(NET_Packet&);
    auto net_Spawn(CSE_Abstract*);
    auto on_a_hud_attach();
    auto script_register(lua_State*);
    auto switch2_Fire();
    ~CWeaponRPG7();
};
