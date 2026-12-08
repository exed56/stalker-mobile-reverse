// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class imotion_position {
public:
    auto advance_animation(float, IKinematicsAnimated&);
    auto collide_animation(float, IKinematicsAnimated&);
    auto collide_not_move(IKinematicsAnimated&);
    auto deinit_bones();
    auto disable_update(bool);
    auto force_calculate_bones(IKinematicsAnimated&);
    imotion_position();
    auto init_bones();
    auto interactive_motion_diagnostic(char const*);
    auto motion_collide(float, IKinematicsAnimated&);
    auto move(float, IKinematicsAnimated&);
    auto move_update();
    auto remove_root_callback();
    auto rootbone_callback(CBoneInstance*);
    auto set_root_callback();
    auto state_end();
    auto state_start();
};
