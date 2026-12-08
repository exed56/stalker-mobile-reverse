// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CInventoryItemObject {
public:
    CInventoryItemObject();
    auto Hit(SHit*);
    auto Load(char const*);
    auto NeedToDestroyObject() const;
    auto OnEvent(NET_Packet&, unsigned short);
    auto OnH_A_Chield();
    auto OnH_A_Independent();
    auto OnH_B_Chield();
    auto OnH_B_Independent(bool);
    auto PH_A_CrPr();
    auto PH_B_CrPr();
    auto PH_I_CrPr();
    auto UpdateCL();
    auto Useful() const;
    auto _construct();
    auto activate_physic_shell();
    auto ef_weapon_type() const;
    auto load(IReader&);
    auto make_Interpolation();
    auto modify_holder_params(float&, float&) const;
    auto net_Destroy();
    auto net_Export(NET_Packet&);
    auto net_Import(NET_Packet&);
    auto net_Spawn(CSE_Abstract*);
    auto on_activate_physic_shell();
    auto reinit();
    auto reload(char const*);
    auto renderable_Render(unsigned int, IRenderable*);
    auto save(NET_Packet&);
    ~CInventoryItemObject();
};
