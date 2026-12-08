// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CWeaponBinoculars {
public:
    auto Action(unsigned short, unsigned int);
    CWeaponBinoculars();
    auto GetBriefInfo(II_BriefInfo&);
    auto Load(char const*);
    auto OnZoomIn();
    auto OnZoomOut();
    auto UpdateCL();
    auto ZoomDec();
    auto ZoomInc();
    auto can_kill() const;
    auto load(IReader&);
    auto net_Destroy();
    auto net_Relcase(IGameObject*);
    auto net_Spawn(CSE_Abstract*);
    auto render_item_ui();
    auto render_item_ui_query();
    auto save(NET_Packet&);
    auto script_register(lua_State*);
    ~CWeaponBinoculars();
};
