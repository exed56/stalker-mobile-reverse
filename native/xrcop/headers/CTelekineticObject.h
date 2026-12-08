// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CTelekineticObject {
public:
    CTelekineticObject();
    auto can_activate(CPhysicsShellHolder*);
    auto check_height();
    auto check_raise_time_out();
    auto enable();
    auto fire(_vector3<float> const&, float);
    auto fire_t(_vector3<float> const&, float);
    auto fire_update();
    auto init(CTelekinesis*, CPhysicsShellHolder*, float, float, unsigned int, bool);
    auto keep();
    auto keep_update();
    auto prepare_keep();
    auto raise(float);
    auto raise_update();
    auto release();
    auto rotate();
    auto set_sound(resptr_core<CSound, resptrcode_sound> const&, resptr_core<CSound, resptrcode_sound> const&);
    auto switch_state(ETelekineticState);
    auto time_fire_elapsed();
    auto time_keep_elapsed();
    auto update_hold_sound();
    auto update_state();
    ~CTelekineticObject();
};
