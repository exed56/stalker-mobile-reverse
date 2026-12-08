// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class monster_aura {
public:
    auto calculate() const;
    auto check_work_condition() const;
    auto get_post_process_factor() const;
    auto load_from_ini(CInifile const*, char const*, bool);
    monster_aura(CBaseMonster*, char const*);
    auto on_monster_death();
    auto override_if_debug(char const*, float) const;
    auto play_detector_sound();
    auto remove_pp_effector();
    auto update_schedule();
    ~monster_aura();
};
