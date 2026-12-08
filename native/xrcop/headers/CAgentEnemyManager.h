// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CAgentEnemyManager {
public:
    auto assign_enemies();
    auto assign_enemy_masks();
    auto assign_wounded();
    auto assigned_wounded(CEntityAlive const*, CAI_Stalker const*);
    auto compute_enemy_danger();
    auto distribute_enemies();
    auto evaluate(CEntityAlive const*, CEntityAlive const*) const;
    auto exchange_enemies(CMemberOrder&, CMemberOrder&);
    auto fill_enemies();
    auto permutate_enemies();
    auto remove_links(IGameObject*);
    auto update();
    auto useful_enemy(CEntityAlive const*, CAI_Stalker const*) const;
    auto wounded_processed(CEntityAlive const*) const;
    auto wounded_processed(CEntityAlive const*, bool);
    auto wounded_processor(CEntityAlive const*);
    auto wounded_processor(CEntityAlive const*, unsigned short const&);
};
