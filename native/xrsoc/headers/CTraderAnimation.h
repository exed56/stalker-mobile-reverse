// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CTraderAnimation {
public:
    auto external_sound_start(char const*);
    auto external_sound_stop();
    auto global_callback(CBlend*);
    auto head_callback(CBlend*);
    auto reinit();
    auto remove_sound();
    auto set_animation(char const*);
    auto set_head_animation(char const*);
    auto set_sound(char const*, char const*);
    auto sound_position();
    auto update_frame();
};
