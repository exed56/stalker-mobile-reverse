// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CMonsterCorpseManager {
public:
    CMonsterCorpseManager();
    auto force_corpse(CEntityAlive const*);
    auto init_external(CBaseMonster*);
    auto reinit();
    auto remove_links(IGameObject*);
    auto unforce_corpse();
    auto update();
    ~CMonsterCorpseManager();
};
