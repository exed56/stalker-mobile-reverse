// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class ui_actor_state_wnd {
public:
    auto Draw();
    auto Show(bool);
    auto UpdateActorInfo(CInventoryOwner*);
    auto UpdateHitZone();
    auto init_from_xml(CUIXml&);
    auto init_from_xml(CUIXml&, char const*);
    auto update_round_states(ui_actor_state_wnd::EStateType, float, float);
    ~ui_actor_state_wnd();
};
