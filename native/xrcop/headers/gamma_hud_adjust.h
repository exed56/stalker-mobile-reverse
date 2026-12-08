// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class gamma_hud_adjust {
public:
    auto enable(bool);
    auto enabled();
    auto get_sample(unsigned short, gamma_hud_adjust::Sample&);
    auto set_value(char const*, float);
    auto set_vector(int, int, float, float, float);
    auto vector(attachable_hud_item const&, int, int);
    auto vector(attachable_hud_item const&, int, int, _vector3<float> const&);
    auto zoom(CWeapon const&, gamma_hud_adjust::Zoom, float);
};
