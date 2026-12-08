// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CWeaponMagazinedWGrenade {
public:
    auto Action(unsigned short, unsigned int);
    auto Attach(CInventoryItem*, bool);
    CWeaponMagazinedWGrenade(ESoundTypes);
    auto CanAttach(CInventoryItem*);
    auto CanDetach(char const*);
    auto CanSwitchToGL();
    auto CurrentZoomFactor();
    auto Detach(char const*, bool);
    auto FireEnd();
    auto GetAmmoCount2(unsigned char) const;
    auto GetBriefInfo(II_BriefInfo&);
    auto GetCurrentHudOffsetIdx();
    auto InitAddons();
    auto IsNecessaryItem(shared_str const&);
    auto LaunchGrenade();
    auto Load(char const*);
    auto OnAnimationEnd(unsigned int);
    auto OnEvent(NET_Packet&, unsigned short);
    auto OnH_B_Independent(bool);
    auto OnMagazineEmpty();
    auto OnShot();
    auto OnStateSwitch(unsigned int, unsigned int);
    auto PerformSwitchGL();
    auto PlayAnimBore();
    auto PlayAnimHide();
    auto PlayAnimIdle();
    auto PlayAnimModeSwitch();
    auto PlayAnimReload();
    auto PlayAnimShoot();
    auto PlayAnimShow();
    auto ReloadMagazine();
    auto SwitchMode();
    auto UpdateGrenadeVisibility(bool);
    auto UpdateSounds();
    auto UseScopeTexture();
    auto Weight() const;
    auto install_upgrade_ammo_class(char const*, bool);
    auto install_upgrade_impl(char const*, bool);
    auto load(IReader&);
    auto net_Destroy();
    auto net_Export(NET_Packet&);
    auto net_Import(NET_Packet&);
    auto net_Spawn(CSE_Abstract*);
    auto save(NET_Packet&);
    auto script_register(lua_State*);
    auto state_Fire(float);
    auto switch2_Reload();
    ~CWeaponMagazinedWGrenade();
};
