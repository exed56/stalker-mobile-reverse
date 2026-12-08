// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CWeaponShotgun {
public:
    auto Action(unsigned short, unsigned int);
    auto AddCartridge(unsigned char);
    CWeaponShotgun();
    auto HaveCartridgeInInventory(unsigned char);
    auto Load(char const*);
    auto OnAnimationEnd(unsigned int);
    auto OnShot();
    auto OnStateSwitch(unsigned int, unsigned int);
    auto PlayAnimAddOneCartridgeWeapon();
    auto PlayAnimCloseWeapon();
    auto PlayAnimOpenWeapon();
    auto Reload();
    auto TriStateReload();
    auto net_Destroy();
    auto net_Export(NET_Packet&);
    auto net_Import(NET_Packet&);
    auto ns_no_open_anim();
    auto ns_play_jam_reload();
    auto script_register(lua_State*);
    auto switch2_AddCartgidge();
    auto switch2_EndReload();
    auto switch2_Fire();
    auto switch2_StartReload();
    ~CWeaponShotgun();
};
