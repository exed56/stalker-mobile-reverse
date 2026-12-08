// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CScriptStackTracker {
public:
    CScriptStackTracker(CScriptEngine*);
    auto print_stack(lua_State*);
    auto script_hook(lua_State*, lua_Debug*);
    ~CScriptStackTracker();
};
