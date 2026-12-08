// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CStalkerAnimationManager {
public:
    CStalkerAnimationManager(CAI_Stalker*);
    auto add_script_animation(char const*, bool, _vector3<float>, _vector3<float>, bool);
    auto add_script_animation(char const*, bool, bool);
    auto aim_animation(unsigned int const&, std::__ndk1::vector<CAniVector, xalloc<CAniVector> > const&, unsigned int const&) const;
    auto assign_bone_blend_callbacks(bool const&);
    auto assign_bone_callbacks();
    auto assign_global_animation(bool&);
    auto assign_head_animation();
    auto assign_legs_animation();
    auto assign_script_animation();
    auto assign_torso_animation();
    auto backward_blend_callbacks() const;
    auto clear_unsafe_callbacks();
    auto forward_blend_callbacks() const;
    auto global_critical_hit();
    auto global_play_callback(CBlend*);
    auto head_play_callback(CBlend*);
    auto legs_assign_direction(float, MonsterSpace::EMovementDirection const&);
    auto legs_move_animation();
    auto legs_no_move_animation();
    auto legs_play_callback(CBlend*);
    auto legs_process_direction(float);
    auto missile_animation(unsigned int, MonsterSpace::EBodyState const&);
    auto need_look_back() const;
    auto no_object_animation(MonsterSpace::EBodyState const&) const;
    auto play_delayed_callbacks();
    auto play_fx(float, int);
    auto play_global();
    auto play_legs();
    auto play_script();
    auto reinit();
    auto reload();
    auto remove_bone_callbacks();
    auto script_play_callback(CBlend*);
    auto torso_play_callback(CBlend*);
    auto unknown_object_animation(unsigned int, MonsterSpace::EBodyState const&) const;
    auto update();
    auto update_impl();
    auto weapon_animation(unsigned int, MonsterSpace::EBodyState const&);
};
