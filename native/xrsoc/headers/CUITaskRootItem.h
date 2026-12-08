// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUITaskRootItem {
public:
    CUITaskRootItem(CUIEventsWnd*);
    auto Init();
    auto MarkSelected(bool);
    auto OnDbClick();
    auto OnMouseAction(float, float, EUIMessages);
    auto OnSwitchDescriptionClicked(CUIWindow*, void*);
    auto SetGameTask(CGameTask*, unsigned short);
    auto Update();
    ~CUITaskRootItem();
};
