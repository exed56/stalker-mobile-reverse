// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CStalkerActionCombatBase {
public:
    CStalkerActionCombatBase(CAI_Stalker*, char const*);
    auto aim_ready();
    auto aim_ready_force_full();
    auto finalize();
    auto fire();
    auto fire_make_sense() const;
    auto initialize();
    auto play_attack_sound(unsigned int, unsigned int, unsigned int, unsigned int, unsigned int);
    auto play_enemy_lost_sound(unsigned int, unsigned int, unsigned int, unsigned int, unsigned int);
    auto play_panic_sound(unsigned int, unsigned int, unsigned int, unsigned int, unsigned int);
    auto play_start_search_sound(unsigned int, unsigned int, unsigned int, unsigned int, unsigned int);
    auto select_queue_params(float const&, unsigned int&, unsigned int&, unsigned int&, unsigned int&) const;
    auto setup_cover(CCoverPoint const&);
};
