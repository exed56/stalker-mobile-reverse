// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class UIUpgrade {
public:
    auto Draw();
    auto OnClick();
    auto OnDbClick();
    auto OnFocusLost();
    auto OnFocusReceive();
    auto OnMouseAction(float, float, EUIMessages);
    auto OnRClick();
    auto Reset();
    UIUpgrade(CUIInventoryUpgradeWnd*, bool);
    auto Update();
    auto attach_point(CUIUpgradePoint*);
    auto get_upgrade();
    auto highlight_relation(bool);
    auto init_upgrade(char const*, CInventoryItem&);
    auto load_from_xml(CUIXml&, int, int, _rect<float> const*, _rect<float> const&);
    auto on_over_window();
    auto set_texture(UIUpgrade::Layer, char const*);
    auto update_item(CInventoryItem*);
    auto update_mask();
    auto update_upgrade_state();
    ~UIUpgrade();
};
