// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CScriptSoundAction {
public:
    auto SetAngles(_vector3<float> const&);
    auto SetBone(char const*);
    auto SetPosition(_vector3<float> const&);
    auto SetSound(CScriptSound const&);
    auto SetSound(char const*);
    auto SetSoundType(ESoundTypes);
    auto script_register(lua_State*);
    ~CScriptSoundAction();
};
