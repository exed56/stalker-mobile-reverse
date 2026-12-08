// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CScriptZone {
public:
    CScriptZone();
    auto active_contact(unsigned short) const;
    auto feel_touch_contact(IGameObject*);
    auto feel_touch_delete(IGameObject*);
    auto feel_touch_new(IGameObject*);
    auto net_Destroy();
    auto net_Relcase(IGameObject*);
    auto net_Spawn(CSE_Abstract*);
    auto reinit();
    auto script_register(lua_State*);
    auto shedule_Update(unsigned int);
    ~CScriptZone();
};
