// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUITreeViewItem {
public:
    auto AddItem(CUITreeViewItem*);
    CUITreeViewItem();
    auto CheckParentMark(CUITreeViewItem*);
    auto Close();
    auto DeleteAllSubItems();
    auto Find(CUITreeViewItem*) const;
    auto Find(char const*) const;
    auto Find(int) const;
    auto GetHierarchyAsText();
    auto MarkArticleAsRead(bool);
    auto OnOpenClose();
    auto OnRootChanged();
    auto Open();
    auto SendMessage(CUIWindow*, short, void*);
    auto SetRoot(bool);
    auto SetText(char const*);
    ~CUITreeViewItem();
};
