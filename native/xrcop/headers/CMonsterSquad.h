// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CMonsterSquad {
public:
    auto Attack_AssignTargetDir(std::__ndk1::vector<CEntity*, xalloc<CEntity*> >&, CEntity const*);
    CMonsterSquad();
    auto GetCommand(CEntity*);
    auto GetCommand(CEntity*, SSquadCommand&);
    auto GetGoal(CEntity*);
    auto GetGoal(CEntity*, SMemberGoal&);
    auto Idle_AssignAction(std::__ndk1::vector<CEntity*, xalloc<CEntity*> >&);
    auto InformSquadAboutEnemy(CEntityAlive const*);
    auto ProcessAttack();
    auto ProcessIdle();
    auto RegisterMember(CEntity*);
    auto RemoveMember(CEntity*);
    auto SquadActive();
    auto UpdateCommand(CEntity const*, SSquadCommand const&);
    auto UpdateGoal(CEntity*, SMemberGoal const&);
    auto UpdateSquadCommands();
    auto assign_monsters_target_dirs(std::__ndk1::vector<CEntity*, xalloc<CEntity*> >&, CEntity const*);
    auto calc_monster_target_dir(CBaseMonster*, CEntity const*);
    auto get_count(CEntity const*, float);
    auto get_index(CEntity*) const;
    auto get_index_in_rat_squad(std::__ndk1::vector<CEntity*, xalloc<CEntity*> >&, CEntity const*);
    auto get_index_in_squad(std::__ndk1::vector<CEntity*, xalloc<CEntity*> >&, CEntity const*) const;
    auto is_locked_corpse(CEntityAlive const*);
    auto is_locked_cover(unsigned int);
    auto lock_corpse(CEntityAlive const*);
    auto lock_cover(unsigned int);
    auto remove_links(IGameObject*);
    auto set_rat_squad_index(CEntity const*);
    auto set_squad_index(CEntity const*);
    auto squad_alife_count();
    auto unlock_corpse(CEntityAlive const*);
    auto unlock_cover(unsigned int);
    ~CMonsterSquad();
};
