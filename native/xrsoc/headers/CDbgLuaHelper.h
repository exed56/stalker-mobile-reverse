// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CDbgLuaHelper {
public:
    CDbgLuaHelper(CScriptDebugger*);
    auto CoverGlobals();
    auto Describe(char*, int, int);
    auto DrawGlobalVariables();
    auto DrawLocalVariables();
    auto DrawStackTrace();
    auto DrawTable(lua_State*, char const*, bool);
    auto DrawVariable(lua_State*, char const*, bool);
    auto DrawVariableInfo(char*);
    auto Eval(char const*, char*, int);
    auto GetCalltip(char const*, char*, int);
    auto GetSource();
    auto OutputTop(lua_State*);
    auto PrepareLua(lua_State*);
    auto PrepareLuaBind();
    auto RestoreGlobals();
    auto UnPrepareLua(lua_State*, int);
    auto errormessageLua(lua_State*);
    auto errormessageLuaBind(lua_State*);
    auto func_hook(lua_State*, lua_Debug*);
    auto hookLua(lua_State*, lua_Debug*);
    auto hookLuaBind(lua_State*);
    auto line_hook(lua_State*, lua_Debug*);
    auto set_lua(lua_State*);
    ~CDbgLuaHelper();
};
