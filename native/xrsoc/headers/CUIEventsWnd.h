// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIEventsWnd {
public:
    CUIEventsWnd();
    auto Draw();
    auto Filter(CGameTask*);
    auto GetDescriptionMode();
    auto Init();
    auto IsTaskDescriptionShown(CGameTask const*) const;
    auto ItemHasDescription(CUISocTaskItem*);
    auto OnFilterChanged(CUIWindow*, void*);
    auto Reload();
    auto ReloadList(bool);
    auto Reset();
    auto SendMessage(CUIWindow*, short, void*);
    auto SetDescriptionMode(bool);
    auto Show(bool);
    auto ShowDescription(CGameTask*, int);
    auto Update();
    ~CUIEventsWnd();
};
