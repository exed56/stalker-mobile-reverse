// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CWrapperAbstractDynamicALife<CSE_ALifeSpaceRestrictor> {
public:
    auto FillProps_static(CSE_ALifeSpaceRestrictor*, char const*, std::__ndk1::vector<PropItem*, xalloc<PropItem*> >*);
    auto STATE_Read_static(CSE_ALifeSpaceRestrictor*, NET_Packet*, unsigned short);
    auto STATE_Write_static(CSE_ALifeSpaceRestrictor*, NET_Packet*);
    auto can_save_static(CSE_ALifeSpaceRestrictor const*);
    auto can_switch_offline_static(CSE_ALifeSpaceRestrictor const*);
    auto can_switch_online_static(CSE_ALifeSpaceRestrictor const*);
    auto init_static(CSE_ALifeSpaceRestrictor*);
    auto interactive_static(CSE_ALifeSpaceRestrictor const*);
    auto keep_saved_data_anyway_static(CSE_ALifeSpaceRestrictor const*);
    auto on_before_register_static(CSE_ALifeSpaceRestrictor*);
    auto on_register_static(CSE_ALifeSpaceRestrictor*);
    auto on_spawn_static(CSE_ALifeSpaceRestrictor*);
    auto on_unregister_static(CSE_ALifeSpaceRestrictor*);
    auto switch_offline_static(CSE_ALifeSpaceRestrictor*);
    auto switch_online_static(CSE_ALifeSpaceRestrictor*);
    auto used_ai_locations_static(CSE_ALifeSpaceRestrictor const*);
};
