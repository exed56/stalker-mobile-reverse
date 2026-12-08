// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CWrapperAbstractMonster<CSE_ALifeMonsterZombie> {
public:
    auto FillProps_static(CSE_ALifeMonsterZombie*, char const*, std::__ndk1::vector<PropItem*, xalloc<PropItem*> >*);
    auto STATE_Read_static(CSE_ALifeMonsterZombie*, NET_Packet*, unsigned short);
    auto STATE_Write_static(CSE_ALifeMonsterZombie*, NET_Packet*);
    auto can_save_static(CSE_ALifeMonsterZombie const*);
    auto can_switch_offline_static(CSE_ALifeMonsterZombie const*);
    auto can_switch_online_static(CSE_ALifeMonsterZombie const*);
    auto g_group_static(CSE_ALifeMonsterZombie*);
    auto g_squad_static(CSE_ALifeMonsterZombie*);
    auto g_team_static(CSE_ALifeMonsterZombie*);
    auto init_static(CSE_ALifeMonsterZombie*);
    auto interactive_static(CSE_ALifeMonsterZombie const*);
    auto keep_saved_data_anyway_static(CSE_ALifeMonsterZombie const*);
    auto on_before_register_static(CSE_ALifeMonsterZombie*);
    auto on_death_static(CSE_ALifeMonsterZombie*, CSE_Abstract*);
    auto on_register_static(CSE_ALifeMonsterZombie*);
    auto on_spawn_static(CSE_ALifeMonsterZombie*);
    auto on_unregister_static(CSE_ALifeMonsterZombie*);
    auto switch_offline_static(CSE_ALifeMonsterZombie*);
    auto switch_online_static(CSE_ALifeMonsterZombie*);
    auto update_static(CSE_ALifeMonsterZombie*);
    auto used_ai_locations_static(CSE_ALifeMonsterZombie const*);
};
