// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CScriptBinderObject {
public:
    CScriptBinderObject(CScriptGameObject*);
    auto load(IReader*);
    auto net_Destroy();
    auto net_Export(NET_Packet*);
    auto net_Import(NET_Packet*);
    auto net_Relcase(CScriptGameObject*);
    auto net_SaveRelevant();
    auto net_Spawn(CSE_ALifeObject*);
    auto reinit();
    auto reload(char const*);
    auto save(NET_Packet*);
    auto script_register(lua_State*);
    auto shedule_Update(unsigned int);
    ~CScriptBinderObject();
};
