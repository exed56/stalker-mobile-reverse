// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CScriptTokenList {
public:
    CScriptTokenList();
    auto add(char const*, int);
    auto clear();
    auto id(char const*);
    auto name(int);
    auto remove(char const*);
    auto script_register(lua_State*);
    auto token(char const*);
    auto token(int);
    ~CScriptTokenList();
};
