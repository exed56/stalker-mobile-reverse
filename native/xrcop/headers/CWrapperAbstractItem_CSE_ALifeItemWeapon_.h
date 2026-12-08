// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CWrapperAbstractItem<CSE_ALifeItemWeapon> {
public:
    auto FillProps_static(CSE_ALifeItemWeapon*, char const*, std::__ndk1::vector<PropItem*, xalloc<PropItem*> >*);
    auto STATE_Read_static(CSE_ALifeItemWeapon*, NET_Packet*, unsigned short);
    auto STATE_Write_static(CSE_ALifeItemWeapon*, NET_Packet*);
    auto bfUseful_static(CSE_ALifeItemWeapon*);
    auto can_save_static(CSE_ALifeItemWeapon const*);
    auto can_switch_offline_static(CSE_ALifeItemWeapon const*);
    auto can_switch_online_static(CSE_ALifeItemWeapon const*);
    auto init_static(CSE_ALifeItemWeapon*);
    auto interactive_static(CSE_ALifeItemWeapon const*);
    auto keep_saved_data_anyway_static(CSE_ALifeItemWeapon const*);
    auto on_before_register_static(CSE_ALifeItemWeapon*);
    auto on_register_static(CSE_ALifeItemWeapon*);
    auto on_spawn_static(CSE_ALifeItemWeapon*);
    auto on_unregister_static(CSE_ALifeItemWeapon*);
    auto switch_offline_static(CSE_ALifeItemWeapon*);
    auto switch_online_static(CSE_ALifeItemWeapon*);
    auto used_ai_locations_static(CSE_ALifeItemWeapon const*);
};
