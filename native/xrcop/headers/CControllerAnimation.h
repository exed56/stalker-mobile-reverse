// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CControllerAnimation {
public:
    auto add_path_rotation(CControllerAnimation::ELegsActionType, float, CControllerAnimation::ELegsActionType);
    auto get_path_rotation(float);
    auto is_moving();
    auto load();
    auto on_event(ControlCom::EEventType, ControlCom::IEventData*);
    auto on_start_control(ControlCom::EControlType);
    auto on_stop_control(ControlCom::EControlType);
    auto on_switch_controller();
    auto reinit();
    auto select_legs_animation();
    auto select_torso_animation();
    auto select_velocity();
    auto set_body_state(CControllerAnimation::ETorsoActionType, CControllerAnimation::ELegsActionType);
    auto set_path_direction();
    auto set_path_params();
    auto update_frame();
};
