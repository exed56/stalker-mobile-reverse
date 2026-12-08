// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CAI_Dog {
public:
    CAI_Dog();
    auto CheckSpecParams(unsigned int);
    auto HitEntityInJump(CEntity const*);
    auto Load(char const*);
    auto UpdateCL();
    auto anim_end_reinit();
    auto animation_end(CBlend*);
    auto can_use_agressive_jump(IGameObject const*);
    auto check_start_conditions(ControlCom::EControlType);
    auto get_attack_rebuild_time();
    auto get_current_animation();
    auto get_custom_anim_state();
    auto get_number_animation();
    auto is_night();
    auto random_anim();
    auto reinit();
    auto reload(char const*);
    auto script_register(lua_State*);
    auto set_current_animation(unsigned int);
    auto set_custom_anim_state(bool);
    auto start_animation();
    ~CAI_Dog();
};
