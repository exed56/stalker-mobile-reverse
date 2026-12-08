// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CWrapperAbstractItem<CSE_ALifeItemWeaponShotGun> {
public:
    auto FillProps_static(CSE_ALifeItemWeaponShotGun*, char const*, std::__ndk1::vector<PropItem*, xalloc<PropItem*> >*);
    auto STATE_Read_static(CSE_ALifeItemWeaponShotGun*, NET_Packet*, unsigned short);
    auto STATE_Write_static(CSE_ALifeItemWeaponShotGun*, NET_Packet*);
    auto bfUseful_static(CSE_ALifeItemWeaponShotGun*);
    auto can_save_static(CSE_ALifeItemWeaponShotGun const*);
    auto can_switch_offline_static(CSE_ALifeItemWeaponShotGun const*);
    auto can_switch_online_static(CSE_ALifeItemWeaponShotGun const*);
    auto init_static(CSE_ALifeItemWeaponShotGun*);
    auto interactive_static(CSE_ALifeItemWeaponShotGun const*);
    auto keep_saved_data_anyway_static(CSE_ALifeItemWeaponShotGun const*);
    auto on_before_register_static(CSE_ALifeItemWeaponShotGun*);
    auto on_register_static(CSE_ALifeItemWeaponShotGun*);
    auto on_spawn_static(CSE_ALifeItemWeaponShotGun*);
    auto on_unregister_static(CSE_ALifeItemWeaponShotGun*);
    auto switch_offline_static(CSE_ALifeItemWeaponShotGun*);
    auto switch_online_static(CSE_ALifeItemWeaponShotGun*);
    auto used_ai_locations_static(CSE_ALifeItemWeaponShotGun const*);
};
