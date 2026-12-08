// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class anti_aim_ability {
public:
    auto activate();
    anti_aim_ability(CBaseMonster*);
    auto calculate_angle() const;
    auto can_detect();
    auto check_start_condition();
    auto check_update_condition() const;
    auto deactivate();
    auto do_deactivate();
    auto load_from_ini(CInifile const*, char const*);
    auto on_monster_death();
    auto start_camera_effector();
    auto update_schedule();
    ~anti_aim_ability();
};
