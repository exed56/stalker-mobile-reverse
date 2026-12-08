// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class non-virtual thunk to CPHSimpleCharacter {
public:
    auto DamageInitiator() const;
    auto DamageInitiatorID() const;
    auto GetAndResetInitiated();
    auto HitCallback() const;
    auto IsInitiated() const;
    auto SetInitiated();
    auto get_Box(_vector3<float>&, _vector3<float>&) const;
    auto get_State(SPHNetState&);
    auto set_State(SPHNetState const&);
};
