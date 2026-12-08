// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIChangeMap {
public:
    CUIChangeMap();
    auto FillUpList();
    auto InitChangeMap(CUIXml&);
    auto OnBtnCancel();
    auto OnBtnOk();
    auto OnItemSelect();
    auto OnKeyboardAction(int, EUIMessages);
    auto SendMessage(CUIWindow*, short, void*);
};
