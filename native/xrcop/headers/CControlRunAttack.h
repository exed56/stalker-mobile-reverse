// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CControlRunAttack {
public:
    auto activate();
    auto check_start_conditions();
    auto load(char const*);
    auto on_event(ControlCom::EEventType, ControlCom::IEventData*);
    auto on_release();
    auto reinit();
};
