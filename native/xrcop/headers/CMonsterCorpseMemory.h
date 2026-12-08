// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CMonsterCorpseMemory {
public:
    CMonsterCorpseMemory();
    auto add_corpse(CEntityAlive const*);
    auto find_best_corpse();
    auto get_corpse();
    auto get_corpse_info();
    auto init_external(CBaseMonster*, unsigned int);
    auto is_valid_corpse(CEntityAlive const*);
    auto remove_links(IGameObject*);
    auto remove_non_actual();
    auto update();
    ~CMonsterCorpseMemory();
};
