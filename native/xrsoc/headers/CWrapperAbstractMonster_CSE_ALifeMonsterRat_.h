// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CWrapperAbstractMonster<CSE_ALifeMonsterRat> {
public:
    auto FillProps_static(CSE_ALifeMonsterRat*, char const*, std::__ndk1::vector<PropItem*, xalloc<PropItem*> >*);
    auto STATE_Read_static(CSE_ALifeMonsterRat*, NET_Packet*, unsigned short);
    auto STATE_Write_static(CSE_ALifeMonsterRat*, NET_Packet*);
    auto can_save_static(CSE_ALifeMonsterRat const*);
    auto can_switch_offline_static(CSE_ALifeMonsterRat const*);
    auto can_switch_online_static(CSE_ALifeMonsterRat const*);
    auto g_group_static(CSE_ALifeMonsterRat*);
    auto g_squad_static(CSE_ALifeMonsterRat*);
    auto g_team_static(CSE_ALifeMonsterRat*);
    auto init_static(CSE_ALifeMonsterRat*);
    auto interactive_static(CSE_ALifeMonsterRat const*);
    auto keep_saved_data_anyway_static(CSE_ALifeMonsterRat const*);
    auto on_before_register_static(CSE_ALifeMonsterRat*);
    auto on_death_static(CSE_ALifeMonsterRat*, CSE_Abstract*);
    auto on_register_static(CSE_ALifeMonsterRat*);
    auto on_spawn_static(CSE_ALifeMonsterRat*);
    auto on_unregister_static(CSE_ALifeMonsterRat*);
    auto switch_offline_static(CSE_ALifeMonsterRat*);
    auto switch_online_static(CSE_ALifeMonsterRat*);
    auto update_static(CSE_ALifeMonsterRat*);
    auto used_ai_locations_static(CSE_ALifeMonsterRat const*);
};
