// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CWrapperAbstractDynamicALife<CSE_ALifePHSkeletonObject> {
public:
    auto FillProps_static(CSE_ALifePHSkeletonObject*, char const*, std::__ndk1::vector<PropItem*, xalloc<PropItem*> >*);
    auto STATE_Read_static(CSE_ALifePHSkeletonObject*, NET_Packet*, unsigned short);
    auto STATE_Write_static(CSE_ALifePHSkeletonObject*, NET_Packet*);
    auto can_save_static(CSE_ALifePHSkeletonObject const*);
    auto can_switch_offline_static(CSE_ALifePHSkeletonObject const*);
    auto can_switch_online_static(CSE_ALifePHSkeletonObject const*);
    auto init_static(CSE_ALifePHSkeletonObject*);
    auto interactive_static(CSE_ALifePHSkeletonObject const*);
    auto keep_saved_data_anyway_static(CSE_ALifePHSkeletonObject const*);
    auto on_before_register_static(CSE_ALifePHSkeletonObject*);
    auto on_register_static(CSE_ALifePHSkeletonObject*);
    auto on_spawn_static(CSE_ALifePHSkeletonObject*);
    auto on_unregister_static(CSE_ALifePHSkeletonObject*);
    auto switch_offline_static(CSE_ALifePHSkeletonObject*);
    auto switch_online_static(CSE_ALifePHSkeletonObject*);
    auto used_ai_locations_static(CSE_ALifePHSkeletonObject const*);
};
