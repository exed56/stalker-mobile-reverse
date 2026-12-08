// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CScriptBinder {
public:
    CScriptBinder(CGameObject*);
    auto clear();
    auto init();
    auto load(IReader&);
    auto net_Destroy();
    auto net_Relcase(IGameObject*);
    auto net_SaveRelevant();
    auto net_Spawn(CSE_Abstract*);
    auto reinit();
    auto reload(char const*);
    auto save(NET_Packet&);
    auto set_object(CScriptBinderObject*);
    auto shedule_Update(unsigned int);
    ~CScriptBinder();
};
