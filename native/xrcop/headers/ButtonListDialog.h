// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class ButtonListDialog {
public:
    ButtonListDialog(char const*);
    auto GetButton(int) const;
    auto Initialize(int);
    auto OnCancel();
    auto OnKeyboardAction(int, EUIMessages);
    auto SendMessage(CUIWindow*, short, void*);
};
