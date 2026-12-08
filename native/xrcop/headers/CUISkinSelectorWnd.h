// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUISkinSelectorWnd {
public:
    CUISkinSelectorWnd(char const*, short);
    auto GetActiveIndex();
    auto Init(char const*);
    auto InitSkins();
    auto OnBtnCancel();
    auto OnBtnOK();
    auto OnKeyLeft();
    auto OnKeyRight();
    auto OnKeyboardAction(int, EUIMessages);
    auto OnMouseAction(float, float, EUIMessages);
    auto SendMessage(CUIWindow*, short, void*);
    auto SetCurSkin(int);
    auto SetVisibleForBtn(ESKINMENU_BTN, bool);
    auto Update();
    auto UpdateSkins();
    ~CUISkinSelectorWnd();
};
