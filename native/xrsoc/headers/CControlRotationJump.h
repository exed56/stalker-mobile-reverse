// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CControlRotationJump {
public:
    auto activate();
    auto build_line_first();
    auto build_line_second();
    auto check_start_conditions();
    auto on_event(ControlCom::EEventType, ControlCom::IEventData*);
    auto on_release();
    auto reinit();
    auto stop_at_once();
};
