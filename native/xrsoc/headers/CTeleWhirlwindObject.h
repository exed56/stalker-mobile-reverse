// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CTeleWhirlwindObject {
public:
    CTeleWhirlwindObject();
    auto can_activate(CPhysicsShellHolder*);
    auto destroy_object(_vector3<float>, float);
    auto fire(_vector3<float> const&);
    auto fire(_vector3<float> const&, float);
    auto init(CTelekinesis*, CPhysicsShellHolder*, float, float, unsigned int, bool);
    auto keep();
    auto raise(float);
    auto raise_update();
    auto release();
    auto set_throw_power(float);
    auto switch_state(ETelekineticState);
};
