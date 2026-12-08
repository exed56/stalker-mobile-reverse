// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIFactionWarWnd {
public:
    CUIFactionWarWnd(UIHint*);
    auto Init();
    auto InitFactions();
    auto Reset();
    auto SendMessage(CUIWindow*, short, void*);
    auto Show(bool);
    auto ShowInfo(bool);
    auto Update();
    auto UpdateInfo();
    auto UpdateWarStates(FactionState const&);
    auto get_max_member_count();
    auto get_max_power();
    auto get_max_resource();
    auto set_amount_enemy_bonus(int);
    auto set_amount_our_bonus(int);
    ~CUIFactionWarWnd();
};
