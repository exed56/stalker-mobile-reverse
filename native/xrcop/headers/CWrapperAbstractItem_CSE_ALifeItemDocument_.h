// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CWrapperAbstractItem<CSE_ALifeItemDocument> {
public:
    auto FillProps_static(CSE_ALifeItemDocument*, char const*, std::__ndk1::vector<PropItem*, xalloc<PropItem*> >*);
    auto STATE_Read_static(CSE_ALifeItemDocument*, NET_Packet*, unsigned short);
    auto STATE_Write_static(CSE_ALifeItemDocument*, NET_Packet*);
    auto bfUseful_static(CSE_ALifeItemDocument*);
    auto can_save_static(CSE_ALifeItemDocument const*);
    auto can_switch_offline_static(CSE_ALifeItemDocument const*);
    auto can_switch_online_static(CSE_ALifeItemDocument const*);
    auto init_static(CSE_ALifeItemDocument*);
    auto interactive_static(CSE_ALifeItemDocument const*);
    auto keep_saved_data_anyway_static(CSE_ALifeItemDocument const*);
    auto on_before_register_static(CSE_ALifeItemDocument*);
    auto on_register_static(CSE_ALifeItemDocument*);
    auto on_spawn_static(CSE_ALifeItemDocument*);
    auto on_unregister_static(CSE_ALifeItemDocument*);
    auto switch_offline_static(CSE_ALifeItemDocument*);
    auto switch_online_static(CSE_ALifeItemDocument*);
    auto used_ai_locations_static(CSE_ALifeItemDocument const*);
};
