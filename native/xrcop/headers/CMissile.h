// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CMissile {
public:
    auto Action(unsigned short, unsigned int);
    CMissile();
    auto Destroy();
    auto ExitContactCallback(bool&, bool, dContact&, SGameMtl*, SGameMtl*);
    auto GetBriefInfo(II_BriefInfo&);
    auto Load(char const*);
    auto OnActiveItem();
    auto OnAnimationEnd(unsigned int);
    auto OnEvent(NET_Packet&, unsigned short);
    auto OnH_A_Chield();
    auto OnH_B_Independent(bool);
    auto OnHiddenItem();
    auto OnMotionMark(unsigned int, motion_marks const&);
    auto OnStateSwitch(unsigned int, unsigned int);
    auto PH_A_CrPr();
    auto State(unsigned int, unsigned int);
    auto Throw();
    auto UpdateCL();
    auto UpdateFireDependencies_internal();
    auto UpdatePosition(Fmatrix const&);
    auto UpdateXForm();
    auto activate_physic_shell();
    auto create_physic_shell();
    auto ef_weapon_type() const;
    auto net_Destroy();
    auto net_Relcase(IGameObject*);
    auto net_Spawn(CSE_Abstract*);
    auto reinit();
    auto render_item_ui();
    auto render_item_ui_query();
    auto setup_physic_shell();
    auto setup_throw_params();
    auto shedule_Update(unsigned int);
    auto spawn_fake_missile();
    ~CMissile();
};
