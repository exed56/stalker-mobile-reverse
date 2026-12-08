// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CHudItem {
public:
    auto ActivateItem();
    CHudItem();
    auto DeactivateItem();
    auto GetHUDmode();
    auto HudItemData() const;
    auto Load(char const*);
    auto OnAnimationEnd(unsigned int);
    auto OnEvent(NET_Packet&, unsigned short);
    auto OnH_A_Chield();
    auto OnH_A_Independent();
    auto OnH_B_Chield();
    auto OnH_B_Independent(bool);
    auto OnMotionMark(unsigned int, motion_marks const&);
    auto OnMoveToRuck(SInvItemPlace const&);
    auto OnMovementChanged(ACTOR_DEFS::EMoveCommand);
    auto OnStateSwitch(unsigned int, unsigned int);
    auto PlayAnimBore();
    auto PlayAnimIdle();
    auto PlayAnimIdleMoving();
    auto PlayAnimIdleMovingCrouch();
    auto PlayAnimIdleSprint();
    auto PlayAnimSound(char const*);
    auto PlayHUDMotion(shared_str const&, int, CHudItem*, unsigned int);
    auto PlayHUDMotion(shared_str const&, shared_str const&, int, CHudItem*, unsigned int);
    auto PlayHUDMotion_noCB(shared_str const&, int);
    auto PlaySound(char const*, _vector3<float> const&);
    auto PlaySound(char const*, _vector3<float> const&, unsigned char);
    auto SendDeactivateItem();
    auto SendHiddenItem();
    auto StopCurrentAnimWithoutCallback();
    auto SwitchState(unsigned int);
    auto TransformDirFromWorldToHud(_vector3<float>&);
    auto TransformPosFromWorldToHud(_vector3<float>&);
    auto TryPlayAnimIdle();
    auto UpdateCL();
    auto UpdateHudAdditonal(Fmatrix&);
    auto WhichHUDAnimationExist(char const*, char const*, bool) const;
    auto _construct();
    auto isHUDAnimationExist(char const*, bool) const;
    auto on_a_hud_attach();
    auto on_b_hud_detach();
    auto renderable_Render(unsigned int, IRenderable*);
    ~CHudItem();
};
