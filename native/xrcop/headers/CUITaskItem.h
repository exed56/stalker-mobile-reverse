// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUITaskItem {
public:
    CUITaskItem();
    auto Init(CUIXml&, char const*);
    auto InitTask(CGameTask*);
    auto OnFocusLost();
    auto OnFocusReceive();
    auto OnMouseAction(float, float, EUIMessages);
    auto OnMouseScroll(float);
    auto SendMessage(CUIWindow*, short, void*);
    auto Update();
};
