// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIInventoryUpgradeWnd {
public:
    auto AskUsing(char const*, char const*);
    CUIInventoryUpgradeWnd();
    auto DBClickOnUIUpgrade(inventory::upgrade::Upgrade const*);
    auto FindUIUpgrade(inventory::upgrade::Upgrade const*);
    auto HighlightHierarchy(shared_str const&);
    auto Init();
    auto InitInventory(CUICellItem*, bool);
    auto LoadCellStates(char const*, char const*, char const*, unsigned int);
    auto LoadCellsBacks(CUIXml&);
    auto LoadSchemes(CUIXml&);
    auto OnMesBoxYes();
    auto Reset();
    auto ResetHighlight();
    auto SelectCellState(char const*);
    auto SetCellState(UIUpgrade::ViewState, char const*, char const*, unsigned int);
    auto SetCurScheme(shared_str const&);
    auto Show(bool);
    auto Update();
    auto UpdateAllUpgrades();
    auto VerirfyCells();
    auto get_manager();
    auto install_item(CInventoryItem&, bool);
    auto set_info_cur_upgrade(inventory::upgrade::Upgrade*);
    ~CUIInventoryUpgradeWnd();
};
