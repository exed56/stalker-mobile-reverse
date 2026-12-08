// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CWrapperAbstractCreature<CSE_ALifeCreatureAbstract> {
public:
    auto FillProps_static(CSE_ALifeCreatureAbstract*, char const*, std::__ndk1::vector<PropItem*, xalloc<PropItem*> >*);
    auto STATE_Read_static(CSE_ALifeCreatureAbstract*, NET_Packet*, unsigned short);
    auto STATE_Write_static(CSE_ALifeCreatureAbstract*, NET_Packet*);
    auto can_save_static(CSE_ALifeCreatureAbstract const*);
    auto can_switch_offline_static(CSE_ALifeCreatureAbstract const*);
    auto can_switch_online_static(CSE_ALifeCreatureAbstract const*);
    auto g_group_static(CSE_ALifeCreatureAbstract*);
    auto g_squad_static(CSE_ALifeCreatureAbstract*);
    auto g_team_static(CSE_ALifeCreatureAbstract*);
    auto init_static(CSE_ALifeCreatureAbstract*);
    auto interactive_static(CSE_ALifeCreatureAbstract const*);
    auto keep_saved_data_anyway_static(CSE_ALifeCreatureAbstract const*);
    auto on_before_register_static(CSE_ALifeCreatureAbstract*);
    auto on_death_static(CSE_ALifeCreatureAbstract*, CSE_Abstract*);
    auto on_register_static(CSE_ALifeCreatureAbstract*);
    auto on_spawn_static(CSE_ALifeCreatureAbstract*);
    auto on_unregister_static(CSE_ALifeCreatureAbstract*);
    auto switch_offline_static(CSE_ALifeCreatureAbstract*);
    auto switch_online_static(CSE_ALifeCreatureAbstract*);
    auto used_ai_locations_static(CSE_ALifeCreatureAbstract const*);
};
