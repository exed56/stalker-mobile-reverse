// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CMonsterEnemyManager {
public:
    CMonsterEnemyManager();
    auto add_enemy(CEntityAlive const*);
    auto enemy_see_me_now() const;
    auto force_enemy(CEntityAlive const*);
    auto get_enemies_count() const;
    auto init_external(CBaseMonster*);
    auto is_enemy(CEntityAlive const*) const;
    auto is_faced(CEntityAlive const*, CEntityAlive const*);
    auto reinit();
    auto remove_links(IGameObject*);
    auto script_enemy();
    auto script_enemy(CEntityAlive const&);
    auto see_enemy_duration() const;
    auto see_enemy_now() const;
    auto see_enemy_now(CEntityAlive const*) const;
    auto see_enemy_recently() const;
    auto see_enemy_recently(CEntityAlive const*) const;
    auto transfer_enemy(CBaseMonster*);
    auto unforce_enemy();
    auto update();
};
