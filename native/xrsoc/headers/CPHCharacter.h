// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CPHCharacter {
public:
    CPHCharacter();
    auto CutVelocity(float, float);
    auto Disable();
    auto Enable();
    auto FreezeContent();
    auto GetSavedVelocity(_vector3<float>&);
    auto UnFreezeContent();
    auto XFORM() const;
    auto fix_body_rotation();
    auto getForce(_vector3<float>&);
    auto get_AngularVel(_vector3<float>&) const;
    auto get_LinearVel(_vector3<float>&) const;
    auto get_State(SPHNetState&);
    auto get_body_position(_vector3<float>&);
    auto mass_Center() const;
    auto setForce(_vector3<float> const&);
    auto set_State(SPHNetState const&);
    ~CPHCharacter();
};
