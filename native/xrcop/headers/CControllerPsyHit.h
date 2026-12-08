// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CControllerPsyHit {
public:
    auto activate();
    auto check_conditions_final();
    auto check_start_conditions();
    auto deactivate();
    auto death_glide_end();
    auto death_glide_start();
    auto hit();
    auto load(char const*);
    auto on_death();
    auto on_event(ControlCom::EEventType, ControlCom::IEventData*);
    auto play_anim();
    auto reinit();
    auto see_enemy();
    auto set_sound_state(CControllerPsyHit::ESoundState);
    auto stop();
    auto tube_ready() const;
    auto update_frame();
};
