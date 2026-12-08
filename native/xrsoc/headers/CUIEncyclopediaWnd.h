// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIEncyclopediaWnd {
public:
    auto AddArticle(shared_str, bool);
    CUIEncyclopediaWnd();
    auto DeleteArticles();
    auto Draw();
    auto FillEncyclopedia();
    auto HasArticle(shared_str);
    auto Init();
    auto ReloadArticles();
    auto Reset();
    auto ResetArticles();
    auto SendMessage(CUIWindow*, short, void*);
    auto SetCurrentArtice(CUITreeViewItem*);
    auto Show(bool);
    auto UpdateArticles();
    ~CUIEncyclopediaWnd();
};
