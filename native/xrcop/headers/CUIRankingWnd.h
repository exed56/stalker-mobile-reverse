// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIRankingWnd {
public:
    CUIRankingWnd();
    auto DrawHint();
    auto Init();
    auto ResetAll();
    auto Show(bool);
    auto SortingLessFunction(CUIWindow*, CUIWindow*);
    auto Update();
    auto add_achievement(CUIXml&, shared_str const&);
    auto add_faction(CUIXml&, shared_str const&);
    auto clear_all_factions();
    auto get_best_monster();
    auto get_favorite_weapon();
    auto get_statistic() const;
    auto update_info();
    ~CUIRankingWnd();
};
