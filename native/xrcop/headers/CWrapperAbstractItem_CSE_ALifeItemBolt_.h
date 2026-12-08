// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CWrapperAbstractItem<CSE_ALifeItemBolt> {
public:
    auto FillProps_static(CSE_ALifeItemBolt*, char const*, std::__ndk1::vector<PropItem*, xalloc<PropItem*> >*);
    auto STATE_Read_static(CSE_ALifeItemBolt*, NET_Packet*, unsigned short);
    auto STATE_Write_static(CSE_ALifeItemBolt*, NET_Packet*);
    auto bfUseful_static(CSE_ALifeItemBolt*);
    auto can_save_static(CSE_ALifeItemBolt const*);
    auto can_switch_offline_static(CSE_ALifeItemBolt const*);
    auto can_switch_online_static(CSE_ALifeItemBolt const*);
    auto init_static(CSE_ALifeItemBolt*);
    auto interactive_static(CSE_ALifeItemBolt const*);
    auto keep_saved_data_anyway_static(CSE_ALifeItemBolt const*);
    auto on_before_register_static(CSE_ALifeItemBolt*);
    auto on_register_static(CSE_ALifeItemBolt*);
    auto on_spawn_static(CSE_ALifeItemBolt*);
    auto on_unregister_static(CSE_ALifeItemBolt*);
    auto switch_offline_static(CSE_ALifeItemBolt*);
    auto switch_online_static(CSE_ALifeItemBolt*);
    auto used_ai_locations_static(CSE_ALifeItemBolt const*);
};
