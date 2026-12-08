// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CWrapperAbstractOnlineOfflineGroup<CSE_ALifeOnlineOfflineGroup> {
public:
    auto FillProps_static(CSE_ALifeOnlineOfflineGroup*, char const*, std::__ndk1::vector<PropItem*, xalloc<PropItem*> >*);
    auto STATE_Read_static(CSE_ALifeOnlineOfflineGroup*, NET_Packet*, unsigned short);
    auto STATE_Write_static(CSE_ALifeOnlineOfflineGroup*, NET_Packet*);
    auto can_save_static(CSE_ALifeOnlineOfflineGroup const*);
    auto can_switch_offline_static(CSE_ALifeOnlineOfflineGroup const*);
    auto can_switch_online_static(CSE_ALifeOnlineOfflineGroup const*);
    auto get_current_task_static(CSE_ALifeOnlineOfflineGroup*);
    auto init_static(CSE_ALifeOnlineOfflineGroup*);
    auto interactive_static(CSE_ALifeOnlineOfflineGroup const*);
    auto keep_saved_data_anyway_static(CSE_ALifeOnlineOfflineGroup const*);
    auto on_before_register_static(CSE_ALifeOnlineOfflineGroup*);
    auto on_register_static(CSE_ALifeOnlineOfflineGroup*);
    auto on_spawn_static(CSE_ALifeOnlineOfflineGroup*);
    auto on_unregister_static(CSE_ALifeOnlineOfflineGroup*);
    auto switch_offline_static(CSE_ALifeOnlineOfflineGroup*);
    auto switch_online_static(CSE_ALifeOnlineOfflineGroup*);
    auto update_static(CSE_ALifeOnlineOfflineGroup*);
    auto used_ai_locations_static(CSE_ALifeOnlineOfflineGroup const*);
};
