// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CScriptWatchAction {
public:
    auto SetWatchBone(char const*);
    auto SetWatchDirection(_vector3<float> const&);
    auto SetWatchObject(CScriptGameObject*);
    auto SetWatchType(SightManager::ESightType);
    auto script_register(lua_State*);
};
