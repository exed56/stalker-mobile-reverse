// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CPureServerObject {
public:
    auto load(IReader&);
    auto load(NET_Packet&);
    auto save(IWriter&);
    auto save(NET_Packet&);
    auto script_register(lua_State*);
};
