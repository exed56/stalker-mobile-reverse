// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CWrapperAbstractDynamicALife<CSE_ALifeObjectProjector> {
public:
    auto FillProps_static(CSE_ALifeObjectProjector*, char const*, std::__ndk1::vector<PropItem*, xalloc<PropItem*> >*);
    auto STATE_Read_static(CSE_ALifeObjectProjector*, NET_Packet*, unsigned short);
    auto STATE_Write_static(CSE_ALifeObjectProjector*, NET_Packet*);
    auto can_save_static(CSE_ALifeObjectProjector const*);
    auto can_switch_offline_static(CSE_ALifeObjectProjector const*);
    auto can_switch_online_static(CSE_ALifeObjectProjector const*);
    auto init_static(CSE_ALifeObjectProjector*);
    auto interactive_static(CSE_ALifeObjectProjector const*);
    auto keep_saved_data_anyway_static(CSE_ALifeObjectProjector const*);
    auto on_before_register_static(CSE_ALifeObjectProjector*);
    auto on_register_static(CSE_ALifeObjectProjector*);
    auto on_spawn_static(CSE_ALifeObjectProjector*);
    auto on_unregister_static(CSE_ALifeObjectProjector*);
    auto switch_offline_static(CSE_ALifeObjectProjector*);
    auto switch_online_static(CSE_ALifeObjectProjector*);
    auto used_ai_locations_static(CSE_ALifeObjectProjector const*);
};
