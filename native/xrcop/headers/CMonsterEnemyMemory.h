// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CMonsterEnemyMemory {
public:
    CMonsterEnemyMemory();
    auto add_enemy(CEntityAlive const*);
    auto add_enemy(CEntityAlive const*, _vector3<float> const&, unsigned int, unsigned int);
    auto find_best_enemy();
    auto get_enemy();
    auto get_enemy_info();
    auto init_external(CBaseMonster*, unsigned int);
    auto remove_links(IGameObject*);
    auto remove_non_actual();
    auto update();
    ~CMonsterEnemyMemory();
};
