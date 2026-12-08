// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class non-virtual thunk to CPHCharacter {
public:
    auto XFORM() const;
    auto get_AngularVel(_vector3<float>&) const;
    auto get_LinearVel(_vector3<float>&) const;
    auto get_State(SPHNetState&);
    auto mass_Center() const;
    auto set_State(SPHNetState const&);
    ~CPHCharacter();
};
