// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CWrapperAbstractItem<CSE_ALifeItemArtefact> {
public:
    auto FillProps_static(CSE_ALifeItemArtefact*, char const*, std::__ndk1::vector<PropItem*, xalloc<PropItem*> >*);
    auto STATE_Read_static(CSE_ALifeItemArtefact*, NET_Packet*, unsigned short);
    auto STATE_Write_static(CSE_ALifeItemArtefact*, NET_Packet*);
    auto bfUseful_static(CSE_ALifeItemArtefact*);
    auto can_save_static(CSE_ALifeItemArtefact const*);
    auto can_switch_offline_static(CSE_ALifeItemArtefact const*);
    auto can_switch_online_static(CSE_ALifeItemArtefact const*);
    auto init_static(CSE_ALifeItemArtefact*);
    auto interactive_static(CSE_ALifeItemArtefact const*);
    auto keep_saved_data_anyway_static(CSE_ALifeItemArtefact const*);
    auto on_before_register_static(CSE_ALifeItemArtefact*);
    auto on_register_static(CSE_ALifeItemArtefact*);
    auto on_spawn_static(CSE_ALifeItemArtefact*);
    auto on_unregister_static(CSE_ALifeItemArtefact*);
    auto switch_offline_static(CSE_ALifeItemArtefact*);
    auto switch_online_static(CSE_ALifeItemArtefact*);
    auto used_ai_locations_static(CSE_ALifeItemArtefact const*);
};
