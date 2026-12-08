// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CScriptBinderObjectWrapper {
public:
    CScriptBinderObjectWrapper(CScriptGameObject*);
    auto load(IReader*);
    auto load_static(CScriptBinderObject*, IReader*);
    auto net_Destroy();
    auto net_Destroy_static(CScriptBinderObject*);
    auto net_Export(NET_Packet*);
    auto net_Export_static(CScriptBinderObject*, NET_Packet*);
    auto net_Import(NET_Packet*);
    auto net_Import_static(CScriptBinderObject*, NET_Packet*);
    auto net_Relcase(CScriptGameObject*);
    auto net_Relcase_static(CScriptBinderObject*, CScriptGameObject*);
    auto net_SaveRelevant();
    auto net_SaveRelevant_static(CScriptBinderObject*);
    auto net_Spawn(CSE_ALifeObject*);
    auto net_Spawn_static(CScriptBinderObject*, CSE_ALifeObject*);
    auto reinit();
    auto reinit_static(CScriptBinderObject*);
    auto reload(char const*);
    auto reload_static(CScriptBinderObject*, char const*);
    auto save(NET_Packet*);
    auto save_static(CScriptBinderObject*, NET_Packet*);
    auto shedule_Update(unsigned int);
    auto shedule_Update_static(CScriptBinderObject*, unsigned int);
    ~CScriptBinderObjectWrapper();
};
