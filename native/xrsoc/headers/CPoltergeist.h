// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CPoltergeist {
public:
    CPoltergeist();
    auto Die(IGameObject*);
    auto ForceFinalAnimation();
    auto Hide();
    auto Hit(SHit*);
    auto Load(char const*);
    auto PhysicalImpulse(_vector3<float> const&);
    auto Show();
    auto StrangeSounds(_vector3<float> const&);
    auto UpdateCL();
    auto UpdateHeight();
    auto check_work_condition() const;
    auto create_movement_manager();
    auto detected_enemy();
    auto get_detection_far_range();
    auto get_detection_far_range_factor();
    auto get_detection_loose_speed();
    auto get_detection_near_range_factor();
    auto get_detection_speed_factor();
    auto get_detection_success_level();
    auto get_post_process_factor() const;
    auto net_Destroy();
    auto net_Relcase(IGameObject*);
    auto net_Spawn(CSE_Abstract*);
    auto on_activate();
    auto on_deactivate();
    auto reinit();
    auto reload(char const*);
    auto remove_pp_effector();
    auto renderable_Render(unsigned int, IRenderable*);
    auto script_register(lua_State*);
    auto shedule_Update(unsigned int);
    auto update_detection();
    ~CPoltergeist();
};
