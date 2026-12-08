// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CAnimationSequencer {
public:
    auto activate();
    auto check_start_conditions();
    auto on_capture();
    auto on_event(ControlCom::EEventType, ControlCom::IEventData*);
    auto on_release();
    auto play_selected();
    auto reset_data();
};
