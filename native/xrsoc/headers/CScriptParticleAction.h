// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CScriptParticleAction {
public:
    auto SetAngles(_vector3<float> const&);
    auto SetBone(char const*);
    auto SetParticle(char const*, bool);
    auto SetPosition(_vector3<float> const&);
    auto SetVelocity(_vector3<float> const&);
    auto script_register(lua_State*);
    ~CScriptParticleAction();
};
