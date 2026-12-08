// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUITaskSubItem {
public:
    CUITaskSubItem(CUIEventsWnd*);
    auto Init();
    auto MarkSelected(bool);
    auto OnActiveObjectiveClicked();
    auto OnDbClick();
    auto OnShowDescriptionClicked(CUIWindow*, void*);
    auto SetGameTask(CGameTask*, unsigned short);
    auto Update();
    ~CUITaskSubItem();
};
