// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CEnemyManager {
public:
    CEnemyManager(CCustomMonster*);
    auto change_from_wounded(CEntityAlive const*, CEntityAlive const*) const;
    auto do_evaluate(CEntityAlive const*) const;
    auto evaluate(CEntityAlive const*) const;
    auto expedient(CEntityAlive const*) const;
    auto ignore_monster_threshold() const;
    auto ignore_monster_threshold(float const&);
    auto is_useful(CEntityAlive const*) const;
    auto max_ignore_monster_distance() const;
    auto max_ignore_monster_distance(float const&);
    auto need_update(bool const&) const;
    auto on_enemy_change(CEntityAlive const*);
    auto process_wounded(bool&);
    auto reload(char const*);
    auto remove_links(IGameObject*);
    auto remove_wounded();
    auto restore_ignore_monster_threshold();
    auto restore_max_ignore_monster_distance();
    auto set_ready_to_save();
    auto try_change_enemy();
    auto update();
    auto useful(CEntityAlive const*) const;
};
