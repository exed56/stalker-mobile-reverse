// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CControlMovementBase {
public:
    auto get_velocity(unsigned int);
    auto get_velocity_from_path();
    auto load(char const*);
    auto load_velocity(char const*, char const*, unsigned int);
    auto reinit();
    auto set_velocity(float, bool);
    auto stop();
    auto stop_accel();
    auto update_frame();
};
