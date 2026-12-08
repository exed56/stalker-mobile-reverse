// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class non-virtual thunk to CControlManagerCustom {
public:
    auto on_event(ControlCom::EEventType, ControlCom::IEventData*);
    auto on_start_control(ControlCom::EControlType);
    auto on_stop_control(ControlCom::EControlType);
    auto reinit();
    ~CControlManagerCustom();
};
