// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CWrapperAbstractItem<CSE_ALifeItemGrenade> {
public:
    auto FillProps_static(CSE_ALifeItemGrenade*, char const*, std::__ndk1::vector<PropItem*, xalloc<PropItem*> >*);
    auto STATE_Read_static(CSE_ALifeItemGrenade*, NET_Packet*, unsigned short);
    auto STATE_Write_static(CSE_ALifeItemGrenade*, NET_Packet*);
    auto bfUseful_static(CSE_ALifeItemGrenade*);
    auto can_save_static(CSE_ALifeItemGrenade const*);
    auto can_switch_offline_static(CSE_ALifeItemGrenade const*);
    auto can_switch_online_static(CSE_ALifeItemGrenade const*);
    auto init_static(CSE_ALifeItemGrenade*);
    auto interactive_static(CSE_ALifeItemGrenade const*);
    auto keep_saved_data_anyway_static(CSE_ALifeItemGrenade const*);
    auto on_before_register_static(CSE_ALifeItemGrenade*);
    auto on_register_static(CSE_ALifeItemGrenade*);
    auto on_spawn_static(CSE_ALifeItemGrenade*);
    auto on_unregister_static(CSE_ALifeItemGrenade*);
    auto switch_offline_static(CSE_ALifeItemGrenade*);
    auto switch_online_static(CSE_ALifeItemGrenade*);
    auto used_ai_locations_static(CSE_ALifeItemGrenade const*);
};
