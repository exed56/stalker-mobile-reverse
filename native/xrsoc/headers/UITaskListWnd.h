// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class UITaskListWnd {
public:
    auto OnBtnClose(CUIWindow*, void*);
    auto OnFocusLost();
    auto OnFocusReceive();
    auto OnMouseAction(float, float, EUIMessages);
    auto OnMouseScroll(float);
    auto SendMessage(CUIWindow*, short, void*);
    auto Show(bool);
    UITaskListWnd();
    auto Update();
    auto UpdateList();
    auto init_from_xml(CUIXml&, char const*);
};
