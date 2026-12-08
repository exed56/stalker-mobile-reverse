// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CWrapperAbstractZone<CSE_ALifeSmartZone> {
public:
    auto FillProps_static(CSE_ALifeSmartZone*, char const*, std::__ndk1::vector<PropItem*, xalloc<PropItem*> >*);
    auto STATE_Read_static(CSE_ALifeSmartZone*, NET_Packet*, unsigned short);
    auto STATE_Write_static(CSE_ALifeSmartZone*, NET_Packet*);
    auto can_save_static(CSE_ALifeSmartZone const*);
    auto can_switch_offline_static(CSE_ALifeSmartZone const*);
    auto can_switch_online_static(CSE_ALifeSmartZone const*);
    auto detect_probability_static(CSE_ALifeSmartZone*);
    auto enabled_static(CSE_ALifeSmartZone const*, CSE_ALifeMonsterAbstract*);
    auto init_static(CSE_ALifeSmartZone*);
    auto interactive_static(CSE_ALifeSmartZone const*);
    auto keep_saved_data_anyway_static(CSE_ALifeSmartZone const*);
    auto on_before_register_static(CSE_ALifeSmartZone*);
    auto on_register_static(CSE_ALifeSmartZone*);
    auto on_spawn_static(CSE_ALifeSmartZone*);
    auto on_unregister_static(CSE_ALifeSmartZone*);
    auto register_npc_static(CSE_ALifeSmartZone*, CSE_ALifeMonsterAbstract*);
    auto smart_touch_static(CSE_ALifeSmartZone*, CSE_ALifeMonsterAbstract*);
    auto suitable_static(CSE_ALifeSmartZone const*, CSE_ALifeMonsterAbstract*);
    auto switch_offline_static(CSE_ALifeSmartZone*);
    auto switch_online_static(CSE_ALifeSmartZone*);
    auto task_static(CSE_ALifeSmartZone*, CSE_ALifeMonsterAbstract*);
    auto unregister_npc_static(CSE_ALifeSmartZone*, CSE_ALifeMonsterAbstract*);
    auto update_static(CSE_ALifeSmartZone*);
    auto used_ai_locations_static(CSE_ALifeSmartZone const*);
};
