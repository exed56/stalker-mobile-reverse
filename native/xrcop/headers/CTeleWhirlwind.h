// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CTeleWhirlwind {
public:
    CTeleWhirlwind();
    auto activate(CPhysicsShellHolder*, float, float, unsigned int, bool);
    auto add_impact(_vector3<float> const&, float);
    auto clear();
    auto clear_impacts();
    auto clear_notrelevant();
    auto draw_out_impact(_vector3<float>&, float&);
    auto play_destroy(CTeleWhirlwindObject*);
    auto reserve_impact(unsigned long);
    auto set_throw_power(float);
};
