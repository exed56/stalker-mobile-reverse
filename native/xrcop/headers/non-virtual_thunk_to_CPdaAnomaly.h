// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class non-virtual thunk to CPdaAnomaly {
public:
    auto Action(unsigned short, unsigned int);
    auto ActivateItem();
    auto DeactivateItem();
    auto Load(char const*);
    auto OnActiveItem();
    auto OnAnimationEnd(unsigned int);
    auto OnEvent(NET_Packet&, unsigned short);
    auto OnH_A_Chield();
    auto OnH_A_Independent();
    auto OnH_B_Chield();
    auto OnH_B_Independent(bool);
    auto OnHiddenItem();
    auto OnMoveToRuck(SInvItemPlace const&);
    auto OnStateSwitch(unsigned int, unsigned int);
    auto SwitchState(unsigned int);
    auto UpdateCL();
    auto UpdateHudAdditonal(Fmatrix&);
    auto _construct();
    auto net_Destroy();
    auto net_Spawn(CSE_Abstract*);
    auto on_renderable_Render(unsigned int, IRenderable*);
    auto renderable_Render(unsigned int, IRenderable*);
};
