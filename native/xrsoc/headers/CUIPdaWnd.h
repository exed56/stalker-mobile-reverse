// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIPdaWnd {
public:
    CUIPdaWnd();
    auto Draw();
    auto DrawHint();
    auto FillDebugTree(CUIDebugState const&);
    auto GetActiveDialog() const;
    auto GetActiveSection() const;
    auto GetTabControl() const;
    auto Init();
    auto NeedCursor() const;
    auto OnControllerAction(int, ControllerAxisState const&, EUIMessages);
    auto OnKeyboardAction(int, EUIMessages);
    auto PdaContentsChanged(pda_section::part);
    auto Reset();
    auto SendMessage(CUIWindow*, short, void*);
    auto SetActiveCaption();
    auto SetActiveDialog(CUIWindow*);
    auto SetActiveSubdialog(shared_str const&);
    auto SetCaption(char const*);
    auto Show(bool);
    auto Show_ContactsWnd(bool);
    auto Show_MapWnd(bool);
    auto Show_SecondTaskWnd(bool);
    auto Update();
    auto UpdatePda();
    auto UpdateRankingWnd();
    ~CUIPdaWnd();
};
