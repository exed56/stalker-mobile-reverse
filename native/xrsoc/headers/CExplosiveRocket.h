// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CExplosiveRocket {
public:
    CExplosiveRocket();
    auto Contact(_vector3<float> const&, _vector3<float> const&);
    auto Load(char const*);
    auto OnEvent(NET_Packet&, unsigned short);
    auto OnH_A_Independent();
    auto OnH_B_Independent(bool);
    auto PH_A_CrPr();
    auto PH_B_CrPr();
    auto PH_I_CrPr();
    auto UpdateCL();
    auto Useful() const;
    auto _construct();
    auto activate_physic_shell();
    auto create_physic_shell();
    auto make_Interpolation();
    auto net_Destroy();
    auto net_Relcase(IGameObject*);
    auto net_Spawn(CSE_Abstract*);
    auto on_activate_physic_shell();
    auto reinit();
    auto reload(char const*);
    auto setup_physic_shell();
    ~CExplosiveRocket();
};
