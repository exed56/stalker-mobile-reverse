// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CControlManagerCustom {
public:
    CControlManagerCustom();
    auto add_ability(ControlCom::EControlType);
    auto add_melee_jump_data(char const*, char const*);
    auto add_rotation_jump_data(char const*, char const*, char const*, char const*, float, unsigned int);
    auto check_attack_jump();
    auto check_if_jump_possible(_vector3<float> const&, bool);
    auto check_jump_over_physics();
    auto check_melee_jump();
    auto check_rotation_jump();
    auto check_run_attack();
    auto check_threaten();
    auto critical_wound(char const*);
    auto fill_rotation_data(SControlRotationJumpData&, char const*, char const*, char const*, char const*, float, unsigned int);
    auto is_jumping();
    auto jump(IGameObject*, SControlJumpData const&);
    auto jump(SControlJumpData const&);
    auto jump(_vector3<float> const&);
    auto jump_if_possible(_vector3<float> const&, CEntityAlive*, bool, bool, bool);
    auto load_jump_data(char const*, char const*, char const*, char const*, unsigned int, unsigned int, unsigned int);
    auto on_event(ControlCom::EEventType, ControlCom::IEventData*);
    auto on_start_control(ControlCom::EControlType);
    auto on_stop_control(ControlCom::EControlType);
    auto reinit();
    auto remove_links(IGameObject*);
    auto script_capture(ControlCom::EControlType);
    auto script_jump(_vector3<float> const&, float);
    auto script_release(ControlCom::EControlType);
    auto seq_add(MotionID);
    auto seq_init();
    auto seq_run(MotionID);
    auto seq_switch();
    auto ta_activate(SAnimationTripleData const&);
    auto ta_deactivate();
    auto ta_fill_data(SAnimationTripleData&, char const*, char const*, char const*, bool, bool, unsigned int);
    auto ta_is_active();
    auto ta_is_active(SAnimationTripleData const&);
    auto ta_pointbreak();
    auto update_frame();
    auto update_schedule();
    ~CControlManagerCustom();
};
