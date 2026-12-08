// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CControl_Manager {
public:
    CControl_Manager(CBaseMonster*);
    auto activate(ControlCom::EControlType);
    auto add(CControl_Com*, ControlCom::EControlType);
    auto build_path_line(CControl_Com*, _vector3<float> const&, unsigned int, unsigned int);
    auto capture(CControl_Com*, ControlCom::EControlType);
    auto capture_pure(CControl_Com*);
    auto check_active_com(CControl_Com*, bool);
    auto check_capturer(CControl_Com*, ControlCom::EControlType);
    auto check_start_conditions(ControlCom::EControlType);
    auto com_type(CControl_Com*);
    auto data(CControl_Com*, ControlCom::EControlType);
    auto deactivate(CControl_Com*);
    auto deactivate(ControlCom::EControlType);
    auto dir_stop(CControl_Com*);
    auto get_capturer(ControlCom::EControlType);
    auto init_external();
    auto install_path_manager(CControlPathBuilder*);
    auto is_base(CControl_Com*);
    auto is_captured(ControlCom::EControlType);
    auto is_captured_pure();
    auto is_locked(CControl_Com*);
    auto is_pure(CControl_Com*);
    auto load(char const*);
    auto lock(CControl_Com*, ControlCom::EControlType);
    auto move_stop(CControl_Com*);
    auto notify(ControlCom::EEventType, ControlCom::IEventData*);
    auto path_stop(CControl_Com*);
    auto reinit();
    auto release(CControl_Com*, ControlCom::EControlType);
    auto release_pure(CControl_Com*);
    auto reload(char const*);
    auto set_base_controller(CControl_Com*, ControlCom::EControlType);
    auto subscribe(CControl_Com*, ControlCom::EEventType);
    auto unlock(CControl_Com*, ControlCom::EControlType);
    auto unsubscribe(CControl_Com*, ControlCom::EEventType);
    auto update_frame();
    auto update_schedule();
    ~CControl_Manager();
};
