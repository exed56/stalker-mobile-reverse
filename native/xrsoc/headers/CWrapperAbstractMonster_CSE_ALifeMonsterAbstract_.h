// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CWrapperAbstractMonster<CSE_ALifeMonsterAbstract> {
public:
    auto FillProps_static(CSE_ALifeMonsterAbstract*, char const*, std::__ndk1::vector<PropItem*, xalloc<PropItem*> >*);
    auto STATE_Read_static(CSE_ALifeMonsterAbstract*, NET_Packet*, unsigned short);
    auto STATE_Write_static(CSE_ALifeMonsterAbstract*, NET_Packet*);
    auto can_save_static(CSE_ALifeMonsterAbstract const*);
    auto can_switch_offline_static(CSE_ALifeMonsterAbstract const*);
    auto can_switch_online_static(CSE_ALifeMonsterAbstract const*);
    auto g_group_static(CSE_ALifeMonsterAbstract*);
    auto g_squad_static(CSE_ALifeMonsterAbstract*);
    auto g_team_static(CSE_ALifeMonsterAbstract*);
    auto init_static(CSE_ALifeMonsterAbstract*);
    auto interactive_static(CSE_ALifeMonsterAbstract const*);
    auto keep_saved_data_anyway_static(CSE_ALifeMonsterAbstract const*);
    auto on_before_register_static(CSE_ALifeMonsterAbstract*);
    auto on_death_static(CSE_ALifeMonsterAbstract*, CSE_Abstract*);
    auto on_register_static(CSE_ALifeMonsterAbstract*);
    auto on_spawn_static(CSE_ALifeMonsterAbstract*);
    auto on_unregister_static(CSE_ALifeMonsterAbstract*);
    auto switch_offline_static(CSE_ALifeMonsterAbstract*);
    auto switch_online_static(CSE_ALifeMonsterAbstract*);
    auto update_static(CSE_ALifeMonsterAbstract*);
    auto used_ai_locations_static(CSE_ALifeMonsterAbstract const*);
};
