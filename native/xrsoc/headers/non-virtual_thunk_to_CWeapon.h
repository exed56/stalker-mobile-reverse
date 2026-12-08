// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class non-virtual thunk to CWeapon {
public:
    auto Action(unsigned short, unsigned int);
    auto ActivationSpeedOverriden(_vector3<float>&, bool);
    auto DumpActiveParams(shared_str const&, CInifile&) const;
    auto FireEnd();
    auto ForceUpdateFireParticles();
    auto GetCurrentHudOffsetIdx();
    auto Hit(SHit*);
    auto IsHudModeNow();
    auto Load(char const*);
    auto LoadFireParams(char const*);
    auto MovingAnimAllowedNow();
    auto NeedToDestroyObject() const;
    auto OnActiveItem();
    auto OnAnimationEnd(unsigned int);
    auto OnEvent(NET_Packet&, unsigned short);
    auto OnH_A_Chield();
    auto OnH_A_Independent();
    auto OnH_B_Chield();
    auto OnH_B_Independent(bool);
    auto OnHiddenItem();
    auto OnStateSwitch(unsigned int, unsigned int);
    auto ParentIsActor();
    auto ParentMayHaveAimBullet();
    auto SendHiddenItem();
    auto SwitchState(unsigned int);
    auto UpdateCL();
    auto UpdateHudAdditonal(Fmatrix&);
    auto UpdateXForm();
    auto activate_physic_shell();
    auto create_physic_shell();
    auto ef_main_weapon_type() const;
    auto ef_weapon_type() const;
    auto load(IReader&);
    auto need_renderable();
    auto net_Destroy();
    auto net_Export(NET_Packet&);
    auto net_Import(NET_Packet&);
    auto net_Spawn(CSE_Abstract*);
    auto on_a_hud_attach();
    auto reinit();
    auto reload(char const*);
    auto render_hud_attachments(unsigned int, IRenderable*, IKinematics*, Fmatrix const&);
    auto render_hud_mode();
    auto renderable_Render(unsigned int, IRenderable*);
    auto save(NET_Packet&);
    auto setup_physic_shell();
    auto shedule_Update(unsigned int);
    ~CWeapon();
};
