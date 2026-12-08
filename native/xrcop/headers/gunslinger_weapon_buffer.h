// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace gunslinger {
class weapon_buffer {
public:
    auto apply_lens_recoil(_vector4<float> const&);
    auto change_brightness(int);
    auto load_brightness(shared_str const&);
    auto lock_by_config(shared_str const&, char const*, bool, void (*)(CWeapon*, int), int);
    auto play_custom_anim(char const*, char const*, void (*)(CWeapon*, int), int, bool, bool);
    auto reload_brightness();
    auto set_brightness(int, bool);
    auto set_lens(gunslinger::lens_zoom);
    auto start_free_shooting(unsigned int);
    auto stop_free_shooting();
    auto time_before_next_shot() const;
    auto update();
    auto update_lens(unsigned int);
    weapon_buffer(CWeapon*);
    ~weapon_buffer();
};
} // namespace gunslinger
